<div align="center">

[![Qevane Lens — Proof Beyond the Present](assets/banner.svg)](https://github.com/tryqevanedevs/qevane-lens)

# Qevane Engineering

**Historical intelligence · Portable evidence · Verifiable infrastructure**

[![X](https://img.shields.io/badge/X-%40QevaneLens-17191d?style=flat-square&logo=x)](https://x.com/QevaneLens)
[![Documentation](https://img.shields.io/badge/Engineering-Documentation-9daebc?style=flat-square)](https://github.com/tryqevanedevs/Qevane-docs)
[![Workspace](https://img.shields.io/badge/Lens-V2.2-ada7c8?style=flat-square)](https://github.com/tryqevanedevs/qevane-lens)

</div>

## Proof Beyond the Present

Blockchain state is constantly changing. Qevane explores how historical observations can be reconstructed, packaged, preserved and examined beyond the moment of execution.

Our development focus is a common evidence format that connects historical data acquisition, deterministic serialization, local verification and content-addressed preservation.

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
| [Sdk](https://github.com/tryqevanedevs/Qevane-sdk) | [![Validate](https://github.com/tryqevanedevs/Qevane-sdk/actions/workflows/validate.yml/badge.svg?branch=main)](https://github.com/tryqevanedevs/Qevane-sdk/actions/workflows/validate.yml) |
| [Archive](https://github.com/tryqevanedevs/Qevane-archive) | [![Validate](https://github.com/tryqevanedevs/Qevane-archive/actions/workflows/validate.yml/badge.svg?branch=main)](https://github.com/tryqevanedevs/Qevane-archive/actions/workflows/validate.yml) |
| [Contracts](https://github.com/tryqevanedevs/Qevane-contracts) | [![Validate](https://github.com/tryqevanedevs/Qevane-contracts/actions/workflows/validate.yml/badge.svg?branch=main)](https://github.com/tryqevanedevs/Qevane-contracts/actions/workflows/validate.yml) |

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
