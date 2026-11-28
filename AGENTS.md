# AGENTS.md

Agent and developer reference for the smaws repository.
For general project background see `README.md` and `DEVELOPERS.md`.

---

## Purpose

Generates OCaml AWS SDK bindings from Smithy JSON model definitions.
Pipeline: Smithy JSON → parse → typed AST → code generation → OCaml source files (promoted into `sdks/`).

---

## Repository map

| Directory | Purpose | Key files |
|-----------|---------|-----------|
| `api-models-aws/` | Smithy model inputs (git submodule, read-only) | `models/<svc>/service/<ver>/<svc>-<ver>.json` |
| `smithy_ast/` | Typed Smithy AST | `Shape.ml` (shape types), `Trait.ml` (trait types), `Endpoint_rules.ml` (endpoint rule set and tests), `Dependencies.ml` (topological sort), `Organize.ml` (partition ops/structures) |
| `smaws_parse/` | Parsing layer | `Smithy.ml` (JSON→AST), `Endpoint_rules_parse.ml` (`smithy.rules#*` traits), `Json.ml`, `Html.ml` |
| `codegen/` | Low-level code generation primitives | `Types.ml`, `Builders.ml`, `Modules.ml`, `Shape_resolver.ml`, `Namespace_resolver.ml`, `SafeNames.ml`, `Endpoint_resolver.ml` (rule set → resolver), `Endpoint_params.ml` (operation context params) |
| `sdkgen/` | Orchestrates generation for one service | `sdkgen.ml` (context type `t`, entry points), `gen_types.ml`, `gen_operations.ml`, `gen_builders.ml`, `gen_serialisers.ml`, `gen_deserialisers.ml`, `gen_module.ml` |
| `bin/` | Generator executable | `AwsGenerator.ml` → `AwsGenerator.exe` |
| `smaws_lib/` | Runtime support library used by all SDKs | `Protocols.ml`, `Sign.ml`, `Auth.ml`, `Config.ml`, `CoreTypes.ml`, `Service.ml` (endpoint selection), `Endpoints.ml` (rule functions), `partitions.json` (vendored) |
| `smaws_lib/http/` | HTTP client stack (eio + httpun) | `http.ml`, `http_eio_client.ml`, `connection_pool.ml` |
| `smaws_lib/protocols_impl/` | Protocol wire implementations | `AwsJson.ml`, `AwsQuery.ml` |
| `sdks/` | Generated SDK libraries (one dir per service) | `Smaws_Clients.ml` (aggregates all), `<svc>/types.ml`, `operations.ml`, `builders.ml`, `serializers.ml`, `deserializers.ml` |
| `codegen_test/` | Codegen unit tests | `SafeNames_test.ml`, `docs_test.ml`, `parselib_tests.ml` |
| `smaws_lib_test/` | Runtime library tests | `request_test_example.ml`, `endpoints_test.ml`, `endpoint_wiring_test.ml`, `endpoint_operation_test.ml`, `sign_test.ml`, `sigv4a_test.ml` (vectors in `sigv4a_vectors/`) |
| `model_tests/` | Protocol conformance tests | `gen.ml`, `protocols/` |
| `endpoint_tests/` | Runs every SDK model's `smithy.rules#endpointTests` | `endpoint_tests.ml`, `gen_registry.ml` |
| `refactorings/` | In-progress design documents | `*.md` (read before touching named subsystems) |

---

## Build

```sh
dune build          # build everything; run after any change to verify it compiles
dune fmt            # always format after build as build changes source code style
```

All build artefacts are under `_build/default/`, mirroring the source layout.
The generator binary is at `_build/default/bin/AwsGenerator.exe`.

---

## Test

```sh
dune runtest                        # run all tests
dune runtest codegen_test           # codegen unit tests only
dune runtest smaws_lib_test         # runtime library tests only
dune runtest model_tests            # protocol conformance tests only
dune runtest endpoint_tests         # endpoint rule-set tests of all SDKs
```

---

## Lint / format

```sh
dune fmt            # formats in place; re-run until it produces no diff
```

There is no separate lint step — `dune build` catches type errors and `dune fmt` enforces style.

---

## Protocol support

| Protocol | Generation | Runtime impl | Covers |
|----------|-----------|--------------|--------|
| AwsJson 1.0 | Done | `smaws_lib/protocols_impl/AwsJson.ml` | All modelled services using this protocol are generated. `awsQueryCompatible` (SQS): sends `x-amzn-query-mode: true`; the `x-amzn-query-error` code/fault go to `Response.metadata.error_code`/`error_type` |
| AwsJson 1.1 | Done | same | All modelled services using AwsJson 1.0/1.1 are generated (168 total) |
| AwsQuery | Done (core) | `smaws_lib/protocols_impl/AwsQuery.ml` | All modelled services using this protocol are generated (CloudFormation, IAM, SNS, …). Passes smithy `aws.protocoltests.query` suite. Pending: idempotency-token auto-fill, request compression |
| restJson 1 | Not started | — | ~224 services |
| restXml | Not started | — | S3, CloudFront |
| EC2 Query | Not started | — | EC2 |

---

## Endpoint resolution

Each SDK's `smithy.rules#endpointRuleSet` is compiled (`codegen/Endpoint_resolver.ml`) into
`Service_metadata.resolve_endpoint`, referenced by the service descriptor's `endpoint_resolver`.
At request time `Service.request_endpoint` resolves the credentials, then binds the built-ins
from `Config.t` (region, `use_fips`, `use_dual_stack`, custom `endpoint`,
`account_id_endpoint_mode`, `sts_use_global_endpoint`) and from the credentials (`account_id` →
`AWS::Auth::AccountId`), plus the operation's parameters (`codegen/Endpoint_params.ml`):
`staticContextParams`, `contextParam` members and `operationContextParams`, whose JMESPath subset
(identifiers, sub-expressions, `[*]`, multi-select lists, `[]`, `keys`) is compiled to code over
the input records. `Sign.sign_request` then signs with the first auth scheme of the endpoint's
`authSchemes` that smaws supports: SigV4 (`signingName`/`signingRegion`) or SigV4a
(`signingName`/`signingRegionSet`); an endpoint listing only unsupported schemes is an error.
Services without a rule set (the protocol-test models) keep the
`https://<endpointPrefix>.<region>.amazonaws.com/` template. `clientContextParams` are not bound,
and configuration settings are read from the environment only (not from `~/.aws/config`). The
partition table is `smaws_lib/partitions.json`, vendored from smithy (source commit in
`smaws_lib/dune`).

## Adding a new SDK

1. Confirm the service model exists:
   `api-models-aws/models/<service-short-name>/service/<version>/<model>.json`
2. Create the SDK directory: `sdks/<service-short-name>/`
3. Generate the `dune` file (from `sdks/`):
   ```sh
   cd sdks && ./service-dune-generate.sh
   ```
   This fills in `service-dune-template` for every service directory that lacks a dune file.
4. Build to generate and promote source files:
   ```sh
   dune build sdks/<service-short-name>/
   ```
5. Register the new library in `sdks/dune` (add `Smaws_Client_<FullName>` to the `libraries` stanza).
6. Add a module alias in `sdks/Smaws_Clients.ml`:
   ```ocaml
   module ServiceName = Smaws_Client_ServiceName
   ```
7. Run `dune build` then `dune fmt` to verify.
8. Refresh the endpoint tests' model list: `dune runtest endpoint_tests` reports a diff on
   `endpoint_tests/dune.inc`; accept it with `dune promote`.

The service's protocol must be implemented before generation will produce working code — check the table above.

---

## Code guidelines

* **Simplify nesting** - avoid nested match statements in favour of Option.* and Result.* combinators with pipes or binding monadic operators (`let (let*) = ...`, `let (let+) = ...`)
- **Naming**: functions and types `snake_case`; type constructors `CamelCase`; modules `Snake_case` (filename `snake_case.ml`, referenced in code as `Snake_case`)
- **No new dependencies** without asking the developer first
- **`base`** is available in `codegen/`, `sdkgen/`, `smaws_parse/`, `smithy_ast/` and must be opened at the top of those libraries and used
* `smaws_lib` must use only the OCaml standard library and its existing dependencies (`mirage-crypto-ec` is there for SigV4a only)
- **Comments**: only when the *why* is non-obvious; never restate what the code already says


