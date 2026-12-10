# Local infrastructure

This is a development-only Docker Compose stack. It uses a synthetic RPC fixture, the actual Python Indexer, the Node CLI and the Go Archive service. No API or contract is deployed publicly.

## Requirements

Git, Python 3, Docker Engine and Docker Compose v2. Run from the engineering hub checkout:

```sh
python3 infrastructure/prepare.py
bash infrastructure/smoke.sh
```

The staging script fetches exact companion Git commits from pins.json. Images use version-tagged upstream bases; they are not digest-pinned production images. npm installs commit-pinned packages, but a full reproducible lockfile and image provenance workflow remain future work.

The smoke test builds the images, starts the fixture and Archive, indexes one synthetic block, constructs a capsule, verifies the independent expected digest, stores it, retrieves it and compares JSON. It stops services on exit but retains the named volume. Use `QEVANE_KEEP_STACK=1 bash infrastructure/smoke.sh` to retain the services, or `docker compose down` to stop them. `docker compose down -v` also deletes the local evidence volume.

Only Archive is exposed to the host, at 127.0.0.1:18782. The fixture is internal. The stack has no public-facing authentication or TLS. Do not expose it to the internet.

## Individual CLI operations

```sh
docker compose run --rm -T --no-deps cli help
docker compose run --rm -T --no-deps cli verify - < examples/capsule.json
```
