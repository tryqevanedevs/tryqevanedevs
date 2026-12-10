#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp="$(mktemp -d)"
cleanup() {
  if [ "${QEVANE_KEEP_STACK:-0}" != 1 ]; then docker compose --profile tools down >/dev/null 2>&1 || true; fi
  rm -rf "$tmp"
}
trap cleanup EXIT
docker compose --profile tools build
docker compose up -d --wait archive rpc-fixture
for i in {1..30}; do
  if curl -sS --max-time 2 http://127.0.0.1:18782/ >/dev/null 2>&1; then break; fi
  sleep 1
done
docker compose run --rm -T --no-deps indexer --rpc http://rpc-fixture:18781 --chain-id 1 --start 42 --end 42 --db /tmp/history.sqlite > "$tmp/observation.json"
docker compose run --rm -T --no-deps cli build - --source synthetic-fixture < "$tmp/observation.json" > "$tmp/capsule.json"
expected="$(python3 -c 'import json; print(json.load(open("examples/capsule.json"))["integrity"])')"
docker compose run --rm -T --no-deps cli verify - "$expected" < "$tmp/capsule.json"
docker compose run --rm -T --no-deps cli store - http://archive:8080 < "$tmp/capsule.json" > "$tmp/id.json"
object_id="$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["objectId"])' "$tmp/id.json")"
docker compose run --rm -T --no-deps cli retrieve "$object_id" http://archive:8080 > "$tmp/restored.json"
python3 - "$tmp/capsule.json" "$tmp/restored.json" <<'PY'
import json,sys
with open(sys.argv[1]) as a, open(sys.argv[2]) as b:
    assert json.load(a) == json.load(b)
print("Qevane Docker round trip passed (synthetic fixture)")
PY
