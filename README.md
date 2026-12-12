<div align="center">

[![Qevane Lens — Proof Beyond the Present](assets/banner.svg)](https://github.com/tryqevanedevs/qevane-lens)

# Qevane Engineering

**Historical intelligence · Portable evidence · Verifiable infrastructure**

**Building on [@Enter_Elysium](https://x.com/Enter_Elysium)**

[![X](https://img.shields.io/badge/X-%40QevaneLens-17191d?style=flat-square&logo=x)](https://x.com/QevaneLens)
[![Documentation](https://img.shields.io/badge/Engineering-Documentation-9daebc?style=flat-square)](https://github.com/tryqevanedevs/Qevane-docs)
[![Workspace](https://img.shields.io/badge/Lens-V2.2-ada7c8?style=flat-square)](https://github.com/tryqevanedevs/qevane-lens)


**Official domain:** [qevane.com](https://qevane.com)

</div>

[Architecture](#system-architecture) · [Repositories](#repository-ecosystem) · [Source explorer](#source-explorer) · [Reference fixture](#reproducible-evidence-reference) · [Protocol lifecycle](#protocol-lifecycle) · [Developer quickstart](#developer-quickstart) · [Verification](#verification-model) · [Engineering checks](#engineering-verification) · [Roadmap](#development-roadmap)

## Official token reference

- **Token:** Qevane ($QEVANE)
- **Contract address:** `0x0311ffdbbfcb1df9442f323ea6e7574b85e5a123`
- **Website:** [qevane.com](https://qevane.com)

Project-provided contract address; on-chain deployment and active utility have not been independently verified.

## Proof Beyond the Present

Blockchain state is constantly changing. Qevane explores how historical observations can be reconstructed, packaged, preserved and examined beyond the moment of execution.

Our development focus is a common evidence format that connects historical data acquisition, deterministic serialization, local verification and content-addressed preservation.

[Developer portal source](https://github.com/tryqevanedevs/Qevane-docs) · Intended hostname: `docs.qevane.com` (activation pending).

## Engineering overview

| Layer | Responsibility | Current boundary |
| :--- | :--- | :--- |
| Acquisition | Read-only EVM JSON-RPC observations | Provider-reported data |
| Normalization | Safe quantities, block hashes, canonical JSON | Local deterministic processing |
| Evidence | State Capsule v1 construction | Selected fields, no chain witnesses |
| Verification | Envelope and SHA-256 checks | Content integrity, not chain authenticity |
| Preservation | Content-addressed local HTTP storage | Single-node development service |
| Commitment | Sender-specific digest registration | Experimental, undeployed contract |
| Experience | Optical workspace and timeline | Browser-local V2.2 |

## System architecture

```mermaid
flowchart TD
    R[Blockchain RPC] --> I[Qevane Indexer]
    I -->|Block observations| P[Qevane Protocol]
    C[Qevane Core] -->|Canonical JSON / SHA-256| P
    C --> V[Qevane Verifier]
    P -->|State Capsule v1| V
    P --> S[Qevane SDK]
    V --> S
    S -->|HTTP| A[Qevane Archive]
    P -. optional digest commitment .-> E[Qevane Contracts]
    L[Qevane Lens V2.2] -. compatible evidence format .-> V
    D[Qevane Docs] -. specifications .-> P
    classDef optical fill:#d5d5ed,stroke:#777e99,color:#17191d;
    classDef data fill:#e0e8ed,stroke:#8194a5,color:#17191d;
    class P,C,V optical;
    class I,S,A data;
```

## Repository ecosystem

| Repository | Engineering responsibility | Stack |
| :--- | :--- | :--- |
| [**Lens**](https://github.com/tryqevanedevs/qevane-lens) | Interactive historical evidence workspace | JavaScript · CSS · HTML |
| [**Core**](https://github.com/tryqevanedevs/Qevane-core) | Deterministic serialization, digests, block normalization | JavaScript · TypeScript declarations |
| [**Protocol**](https://github.com/tryqevanedevs/Qevane-protocol) | State Capsule construction and export | Node.js |
| [**Verifier**](https://github.com/tryqevanedevs/Qevane-verifier) | Envelope and independent digest checks | Node.js |
| [**Indexer**](https://github.com/tryqevanedevs/Qevane-indexer) | Read-only RPC observations and local history | Python · SQLite |
| [**SDK**](https://github.com/tryqevanedevs/Qevane-sdk) | Developer interfaces and archive client | JavaScript · TypeScript declarations |
| [**Archive**](https://github.com/tryqevanedevs/Qevane-archive) | Local content-addressed HTTP storage | Go |
| [**Contracts**](https://github.com/tryqevanedevs/Qevane-contracts) | Experimental sender-specific digest commitments | Solidity · Foundry |
| [**Docs**](https://github.com/tryqevanedevs/Qevane-docs) | Architecture, specifications and integration guides | Markdown · Mermaid |

## Runtime engineering expansion

The runtime baseline connects a configured read-only RPC, API, SDK, local Go Archive and checkpointed worker. The [cross-repository integration suite](https://github.com/tryqevanedevs/Qevane-integration/actions) and [Docker Compose validation](https://github.com/tryqevanedevs/Qevane-infra/actions) have passed against a synthetic local fixture. The separate trie inclusion verifier checks a caller-supplied root, not canonical chain identity. The Lens frontend is not yet connected to a deployed backend. No live Elysium RPC, public production deployment or independent chain authentication has been verified.

| Component | Responsibility | Stack |
| :--- | :--- | :--- |
| [**api**](https://github.com/tryqevanedevs/Qevane-api) | Backend API, RPC observations and capsule gateway | Node.js |
| [**node**](https://github.com/tryqevanedevs/Qevane-node) | Checkpointed archive worker | Node.js |
| [**proofs**](https://github.com/tryqevanedevs/Qevane-proofs) | Merkle Patricia trie inclusion against a supplied root | Node.js · ethers |
| [**sync**](https://github.com/tryqevanedevs/Qevane-sync) | Bounded historical backfill and fork detection | Python · SQLite |
| [**infra**](https://github.com/tryqevanedevs/Qevane-infra) | Pinned local multi-service deployment | Docker Compose |
| [**observability**](https://github.com/tryqevanedevs/Qevane-observability) | Health probes, metrics and alert rules | Node.js · Prometheus |
| [**benchmarks**](https://github.com/tryqevanedevs/Qevane-benchmarks) | Bounded HTTP latency and throughput measurements | Node.js |
| [**integration**](https://github.com/tryqevanedevs/Qevane-integration) | Cross-repository synthetic RPC and archive tests | Node.js · Go |

Start with [local deployment](https://github.com/tryqevanedevs/Qevane-infra) or [integration checks](https://github.com/tryqevanedevs/Qevane-integration). Feature and hardening branches are development starting points, not completed feature releases.

## Source explorer

A reproducible snapshot of the companion repositories, with direct links to implementation and validation files at their recorded commits.

| Component | Source | Validation / reference | Snapshot |
| :--- | :--- | :--- | :--- |
| [qevane-lens](https://github.com/tryqevanedevs/qevane-lens) | [app.js](https://github.com/tryqevanedevs/qevane-lens/blob/da9c5b4ccaeb8cd28c46e92fb42657ed4fbb0299/app.js) | [tests/core.test.cjs](https://github.com/tryqevanedevs/qevane-lens/blob/da9c5b4ccaeb8cd28c46e92fb42657ed4fbb0299/tests/core.test.cjs) | [`da9c5b4`](https://github.com/tryqevanedevs/qevane-lens/commit/da9c5b4ccaeb8cd28c46e92fb42657ed4fbb0299) |
| [Qevane-core](https://github.com/tryqevanedevs/Qevane-core) | [src/index.js](https://github.com/tryqevanedevs/Qevane-core/blob/d59d445682e07ee1d0a88b0cfcc0d5b7cea2d92c/src/index.js) | [test/core.test.js](https://github.com/tryqevanedevs/Qevane-core/blob/d59d445682e07ee1d0a88b0cfcc0d5b7cea2d92c/test/core.test.js) | [`d59d445`](https://github.com/tryqevanedevs/Qevane-core/commit/d59d445682e07ee1d0a88b0cfcc0d5b7cea2d92c) |
| [Qevane-protocol](https://github.com/tryqevanedevs/Qevane-protocol) | [src/index.js](https://github.com/tryqevanedevs/Qevane-protocol/blob/e53446b41bddca45b92c6626ebc2c70483121afd/src/index.js) | [test/protocol.test.js](https://github.com/tryqevanedevs/Qevane-protocol/blob/e53446b41bddca45b92c6626ebc2c70483121afd/test/protocol.test.js) | [`e53446b`](https://github.com/tryqevanedevs/Qevane-protocol/commit/e53446b41bddca45b92c6626ebc2c70483121afd) |
| [Qevane-verifier](https://github.com/tryqevanedevs/Qevane-verifier) | [src/index.js](https://github.com/tryqevanedevs/Qevane-verifier/blob/de5adf68a7d8b4819ab1457f229596bb0bbceb64/src/index.js) | [test/verifier.test.js](https://github.com/tryqevanedevs/Qevane-verifier/blob/de5adf68a7d8b4819ab1457f229596bb0bbceb64/test/verifier.test.js) | [`de5adf6`](https://github.com/tryqevanedevs/Qevane-verifier/commit/de5adf68a7d8b4819ab1457f229596bb0bbceb64) |
| [Qevane-indexer](https://github.com/tryqevanedevs/Qevane-indexer) | [indexer.py](https://github.com/tryqevanedevs/Qevane-indexer/blob/e013b4951da0a2094513be7297d142069c730fde/indexer.py) | [tests/test_indexer.py](https://github.com/tryqevanedevs/Qevane-indexer/blob/e013b4951da0a2094513be7297d142069c730fde/tests/test_indexer.py) | [`e013b49`](https://github.com/tryqevanedevs/Qevane-indexer/commit/e013b4951da0a2094513be7297d142069c730fde) |
| [Qevane-sdk](https://github.com/tryqevanedevs/Qevane-sdk) | [src/index.js](https://github.com/tryqevanedevs/Qevane-sdk/blob/7a10570124f3fb8cdd446d5481c2ce8732be67d3/src/index.js) | [test/integration.test.js](https://github.com/tryqevanedevs/Qevane-sdk/blob/7a10570124f3fb8cdd446d5481c2ce8732be67d3/test/integration.test.js) | [`7a10570`](https://github.com/tryqevanedevs/Qevane-sdk/commit/7a10570124f3fb8cdd446d5481c2ce8732be67d3) |
| [Qevane-archive](https://github.com/tryqevanedevs/Qevane-archive) | [main.go](https://github.com/tryqevanedevs/Qevane-archive/blob/4374483e4069f4f9e41852579a1cfcee8ebd5d51/main.go) | [main_test.go](https://github.com/tryqevanedevs/Qevane-archive/blob/4374483e4069f4f9e41852579a1cfcee8ebd5d51/main_test.go) | [`4374483`](https://github.com/tryqevanedevs/Qevane-archive/commit/4374483e4069f4f9e41852579a1cfcee8ebd5d51) |
| [Qevane-contracts](https://github.com/tryqevanedevs/Qevane-contracts) | [src/EvidenceRegistry.sol](https://github.com/tryqevanedevs/Qevane-contracts/blob/9ffe343d5c84efec0a31b0926e57266604c63cae/src/EvidenceRegistry.sol) | [test/EvidenceRegistry.t.sol](https://github.com/tryqevanedevs/Qevane-contracts/blob/9ffe343d5c84efec0a31b0926e57266604c63cae/test/EvidenceRegistry.t.sol) | [`9ffe343`](https://github.com/tryqevanedevs/Qevane-contracts/commit/9ffe343d5c84efec0a31b0926e57266604c63cae) |
| [Qevane-docs](https://github.com/tryqevanedevs/Qevane-docs) | [spec/state-capsule-v1.md](https://github.com/tryqevanedevs/Qevane-docs/blob/6a4c367f638d43bf645f57b7298d6f4c79478868/spec/state-capsule-v1.md) | [guides/local-integration.md](https://github.com/tryqevanedevs/Qevane-docs/blob/6a4c367f638d43bf645f57b7298d6f4c79478868/guides/local-integration.md) | [`6a4c367`](https://github.com/tryqevanedevs/Qevane-docs/commit/6a4c367f638d43bf645f57b7298d6f4c79478868) |

The [machine-readable baseline](baseline.json) records full commit identifiers. This is a source snapshot, not a deployed release.

## Protocol lifecycle

```mermaid
sequenceDiagram
    participant RPC as JSON-RPC
    participant I as Indexer
    participant P as Protocol
    participant C as Core
    participant V as Verifier
    participant S as SDK
    participant A as Archive
    I->>RPC: eth_getBlockByNumber
    RPC-->>I: Provider-reported block
    I->>I: Normalize and persist observation
    I-->>P: JSON observation
    P->>C: Canonicalize and hash payload
    C-->>P: SHA-256 digest
    P-->>S: State Capsule v1
    S->>V: Check envelope and digest
    V-->>S: Integrity result
    S->>A: POST /objects
    A-->>S: Raw-byte object ID
    S->>A: GET /objects/id
    A-->>S: Stored JSON
    S->>S: Recheck object and capsule digests
```

This is the local component interaction model. The SDK integration test uses a mocked Archive transport; the Lens frontend does not currently call this service.

### Evidence envelope

```text
StateCapsule
├── payload
│   ├── format          qevane.state-capsule/1
│   ├── source          rpc-observation | synthetic-fixture
│   ├── block           number, date, protocol, authenticated
│   ├── scope           selected evidence fields
│   ├── coverage        completeness, chainWitnesses
│   └── state           selected state observations
├── algorithm           SHA-256
└── integrity           canonical payload digest
```

A block observation can also carry its hash, timestamp, state root, receipts root and an optional chain ID. Those fields are not authenticated witnesses. The browser can include code and dependency fields; the standalone Protocol builder currently supports the state scope.

### Deterministic digest

```text
canonical(payload) = recursively sorted JSON object keys
                     + preserved array order
                     + JSON scalar serialization

integrity = hex(SHA-256(UTF8(canonical(payload))))
objectId  = hex(SHA-256(raw stored JSON bytes))
```

The digest is a project-specific canonical JSON representation, not a claim of RFC 8785 conformance. The two identifiers are not interchangeable. See the [wire specification](https://github.com/tryqevanedevs/Qevane-docs/blob/main/spec/state-capsule-v1.md).

## Reproducible evidence reference

[![Reference capsule](https://github.com/tryqevanedevs/tryqevanedevs/actions/workflows/reference.yml/badge.svg?branch=main)](https://github.com/tryqevanedevs/tryqevanedevs/actions/workflows/reference.yml)

This profile repository also includes a synthetic State Capsule, its source observation, and a four-case regression suite importing the actual commit-pinned Core, Protocol and Verifier packages.

| Field | Reference value |
| :--- | :--- |
| Source | Synthetic fixture |
| Block | 42 (illustrative) |
| Transaction count | 2 |
| Gas used / limit | 100 / 200 |
| Algorithm | SHA-256 |
| Chain authenticated | false |

**Expected canonical digest**

```text
df3bd90324db9c6873c9c6b5a0a45d612476a9db80d789828cf915ea8db2781b
```

[Observation JSON](examples/observation.json) · [Complete capsule JSON](examples/capsule.json) · [Regression suite](test/reference.test.js)

```bash
git clone https://github.com/tryqevanedevs/tryqevanedevs.git
cd tryqevanedevs
npm install --ignore-scripts
npm test
```

The fixture's expected digest was calculated independently from its canonical JSON. The regression suite checks compatibility, hash reproduction, tamper detection and the difference between a recomputed digest and an independently supplied expected digest. It does not prove a real historical block.

## Dependency matrix

| Component | Dependencies / interface | Output |
| :--- | :--- | :--- |
| Core | Node crypto | Canonical text, digest, normalized block |
| Indexer | RPC + Python stdlib + SQLite | JSON Lines observations |
| Protocol | Commit-pinned Core | State Capsule JSON |
| Verifier | Commit-pinned Core | Integrity result |
| SDK | Commit-pinned Protocol + Verifier | Client functions and Archive HTTP transport |
| Archive | Go standard library | Raw JSON object / object ID |
| Contracts | Solidity / EVM | Sender-specific commitment record |
| Lens | Native browser APIs | Local capsule JSON |
| Docs | Shared wire format | Engineering reference |

## Developer quickstart

### 01 / Construct and inspect a capsule

The bundled input is a **synthetic fixture**. Run locally with Git and Node.js 20 or later.

```bash
git clone https://github.com/tryqevanedevs/Qevane-protocol.git
git clone https://github.com/tryqevanedevs/Qevane-verifier.git

cd Qevane-protocol
npm install --ignore-scripts
node src/cli.js --fixture examples/observation.json > ../capsule.json

cd ../Qevane-verifier
npm install --ignore-scripts
node src/cli.js ../capsule.json
```

### 02 / Start local evidence storage

```bash
git clone https://github.com/tryqevanedevs/Qevane-archive.git
cd Qevane-archive
go test ./...
go run . -dir .qevane-data -listen 127.0.0.1:8080
```

### 03 / Integrate with the SDK

Clone [Qevane SDK](https://github.com/tryqevanedevs/Qevane-sdk), install its pinned dependencies with `npm install --ignore-scripts`, then run the following example from a file inside the SDK checkout with the local Archive service running.

```javascript
import { readFileSync } from 'node:fs';
import {
  buildCapsule,
  verifyCapsule,
  ArchiveClient
} from './src/index.js';

const observation = JSON.parse(
  readFileSync('../Qevane-protocol/examples/observation.json', 'utf8')
);

const capsule = buildCapsule(observation, {
  source: 'synthetic-fixture'
});

const result = verifyCapsule(capsule);
if (!result.schemaValid || !result.integrityValid) {
  throw new Error('Evidence integrity check failed');
}

const archive = new ArchiveClient('http://127.0.0.1:8080');
const objectId = await archive.store(capsule);
const restored = await archive.retrieve(objectId);

console.log({ objectId, integrity: restored.integrity });
```

The package is not published to npm. For actual RPC observations and the complete local workflow, see the [integration guide](https://github.com/tryqevanedevs/Qevane-docs/blob/main/guides/local-integration.md).

## Verification model

| Check | Meaning |
| :--- | :--- |
| `schemaValid` | Basic supported envelope structure |
| `integrityValid` | Recomputed payload digest matches the supplied digest |
| `expectedDigestMatches` | Comparison against an optional independent digest; null if omitted |
| `chainAuthenticated` | Always false in this baseline |

An attacker can modify a payload and recompute its included digest. A trusted external digest is necessary to detect that substitution. Neither a matching digest nor a commitment registry authenticates the underlying historical state.

### Evidence threat model

| Failure mode | Current control | Remaining boundary |
| :--- | :--- | :--- |
| Payload modification | Recompute canonical digest | Trusted expected digest needed to resist rehashing |
| Archive file corruption | SHA-256 of raw stored bytes | No replication or availability guarantees |
| Invalid RPC response | Quantity, hash and field validation | Provider authenticity and finality are not established |
| Cross-version drift | Commit-pinned dependencies and reference fixture | Future migration policy needed |
| False proof claim | Explicit chainAuthenticated=false | Authenticated state and receipt proofs not implemented |

### Archive interface

| Method | Path | Purpose |
| :--- | :--- | :--- |
| POST | `/objects` | Store JSON, maximum 2 MiB; return content ID |
| GET | `/objects/{id}` | Retrieve exact JSON bytes after storage integrity check |

The SDK also checks the returned object's digest and its internal capsule integrity. The local service must not be exposed publicly without authentication, quotas and TLS.

### Optional commitment interface

```solidity
function register(bytes32 digest) external;
```

The experimental registry records a digest for a sender and the block number, rejects zero and duplicate sender/digest registrations. Use the canonical payload digest with a `0x` prefix, not the Archive object ID. The contract is not audited or deployed.

## Technology

![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=flat-square&logo=javascript&logoColor=black)
![Node.js](https://img.shields.io/badge/Node.js-339933?style=flat-square&logo=nodedotjs&logoColor=white)
![TypeScript](https://img.shields.io/badge/TypeScript%20declarations-3178C6?style=flat-square&logo=typescript&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white)
![Go](https://img.shields.io/badge/Go-00ADD8?style=flat-square&logo=go&logoColor=white)
![Solidity](https://img.shields.io/badge/Solidity-363636?style=flat-square&logo=solidity&logoColor=white)
![SQLite](https://img.shields.io/badge/SQLite-003B57?style=flat-square&logo=sqlite&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/GitHub%20Actions-2088FF?style=flat-square&logo=githubactions&logoColor=white)

## Engineering verification

| Component | Automated checks |
| :--- | :--- |
| [Core](https://github.com/tryqevanedevs/Qevane-core) | [![Validate](https://github.com/tryqevanedevs/Qevane-core/actions/workflows/validate.yml/badge.svg?branch=main)](https://github.com/tryqevanedevs/Qevane-core/actions/workflows/validate.yml) |
| [Protocol](https://github.com/tryqevanedevs/Qevane-protocol) | [![Validate](https://github.com/tryqevanedevs/Qevane-protocol/actions/workflows/validate.yml/badge.svg?branch=main)](https://github.com/tryqevanedevs/Qevane-protocol/actions/workflows/validate.yml) |
| [Verifier](https://github.com/tryqevanedevs/Qevane-verifier) | [![Validate](https://github.com/tryqevanedevs/Qevane-verifier/actions/workflows/validate.yml/badge.svg?branch=main)](https://github.com/tryqevanedevs/Qevane-verifier/actions/workflows/validate.yml) |
| [Indexer](https://github.com/tryqevanedevs/Qevane-indexer) | [![Validate](https://github.com/tryqevanedevs/Qevane-indexer/actions/workflows/validate.yml/badge.svg?branch=main)](https://github.com/tryqevanedevs/Qevane-indexer/actions/workflows/validate.yml) |
| [SDK](https://github.com/tryqevanedevs/Qevane-sdk) | [![Validate](https://github.com/tryqevanedevs/Qevane-sdk/actions/workflows/validate.yml/badge.svg?branch=main)](https://github.com/tryqevanedevs/Qevane-sdk/actions/workflows/validate.yml) |
| [Archive](https://github.com/tryqevanedevs/Qevane-archive) | [![Validate](https://github.com/tryqevanedevs/Qevane-archive/actions/workflows/validate.yml/badge.svg?branch=main)](https://github.com/tryqevanedevs/Qevane-archive/actions/workflows/validate.yml) |
| [Contracts](https://github.com/tryqevanedevs/Qevane-contracts) | [![Validate](https://github.com/tryqevanedevs/Qevane-contracts/actions/workflows/validate.yml/badge.svg?branch=main)](https://github.com/tryqevanedevs/Qevane-contracts/actions/workflows/validate.yml) |

### Validation pipeline

```mermaid
flowchart LR
    A[Push or pull request] --> B[GitHub Actions checkout]
    B --> C[Runtime setup]
    C --> D[Dependency install if required]
    D --> E[Unit or integration checks]
    E --> F[Workflow conclusion]
```

| Runtime | Validation command |
| :--- | :--- |
| Node.js / Core, Protocol, Verifier, SDK | `npm test` |
| Python / Indexer | `python3 -m unittest discover -s tests` |
| Go / Archive | `go test ./...` |
| Foundry / Contracts | `forge test` |
| Lens | `npm run validate` |

Badges report the actual GitHub workflow state; they are not production uptime or security audit indicators.

## Local ecosystem integration

[![Local ecosystem integration](https://github.com/tryqevanedevs/tryqevanedevs/actions/workflows/integration.yml/badge.svg?branch=main)](https://github.com/tryqevanedevs/tryqevanedevs/actions/workflows/integration.yml)

The engineering hub includes a second workflow exercising the actual Python Indexer and compiled Go Archive with the upgraded SDK and its pinned Protocol, Verifier and Core dependencies. The RPC server is an explicitly synthetic local fixture.

```mermaid
flowchart LR
    R[Local RPC fixture] --> I[Python Indexer + SQLite]
    I --> P[Protocol]
    C[Core] --> P
    C --> V[Verifier]
    P --> S[SDK]
    V --> S
    S <-->|Local HTTP| A[Compiled Go Archive]
```

The suite checks the reference capsule, expected digest, round-trip storage, rejection of a modified capsule and a missing object. See the [integration manifest](integration/baseline.json), [fixture server](integration/rpc_fixture.py) and [round-trip assertions](integration/roundtrip.js). The V3 source explorer remains a historical pinned snapshot. The newer implementation references are in the integration manifest. Contract tests are separate; the browser frontend remains V2.2.

## Local container infrastructure

[![Docker integration](https://github.com/tryqevanedevs/tryqevanedevs/actions/workflows/docker.yml/badge.svg?branch=main)](https://github.com/tryqevanedevs/tryqevanedevs/actions/workflows/docker.yml)

The engineering hub now includes a development-only Compose environment with a synthetic RPC fixture, Python Indexer, Node CLI and Go Archive. Run the [local infrastructure guide](infrastructure/README.md) to reproduce the round trip. Source is pinned in [pins.json](infrastructure/pins.json). This is not public backend deployment.

- [CLI implementation](https://github.com/tryqevanedevs/Qevane-sdk/blob/main/bin/qevane.js)
- [Rust integrity implementation](https://github.com/tryqevanedevs/Qevane-core/tree/main/rust): safe-integer canonical JSON subset, cross-language digest tests

## Engineering milestones

| Track | Implemented foundation | Next engineering target |
| :--- | :--- | :--- |
| Data | RPC observation normalization, local SQLite | Reorg handling and finality policy |
| Evidence | Canonical format, capsule construction | Authenticated headers and witness schemas |
| Verification | SHA-256 envelope checks | State and receipt proof validation |
| Storage | Local content addressing | Access controls, replication and retention |
| Integration | Node SDK and browser-compatible wire format | Hosted API and actual browser integration |
| Settlement | Experimental commitment registry | Contract review, audit and deployment design |

## Development roadmap

- [x] Browser workspace V2.2 and local capsule workflows
- [x] Initial multi-repository engineering baseline
- [x] Canonical evidence format and commit-pinned Node dependencies
- [x] Local indexing, archive and SDK implementations
- [ ] Hosted backend and frontend integration
- [ ] Authenticated headers and blockchain state/receipt proof verification
- [ ] Distributed retention and production security review
- [ ] Contract audit, deployment and settlement design

## Trust boundaries

The current implementations are development baselines. SHA-256 verifies content integrity, not the authenticity of a blockchain observation. RPC connectivity, hosted integration, distributed storage and smart contract deployment are not represented as production services. No token utility is asserted to be active.

Read the [State Capsule specification](https://github.com/tryqevanedevs/Qevane-docs/blob/main/spec/state-capsule-v1.md) and [local integration guide](https://github.com/tryqevanedevs/Qevane-docs/blob/main/guides/local-integration.md) to explore the engineering model.

---

<div align="center">

**QEVANE LENS**  
Proof Beyond the Present

[Product workspace](https://github.com/tryqevanedevs/qevane-lens) · [Technical documentation](https://github.com/tryqevanedevs/Qevane-docs) · [@QevaneLens](https://x.com/QevaneLens)

</div>
