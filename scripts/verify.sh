#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

SCOOP_HBS_BIN="${SCOOP_HBS_BIN:-scoop}"
"$SCOOP_HBS_BIN" fmt . cli examples/basic --check
"$SCOOP_HBS_BIN" check . --tests --release --locked
"$SCOOP_HBS_BIN" check cli --release --locked
"$SCOOP_HBS_BIN" check examples/basic --release --locked
"$SCOOP_HBS_BIN" test . --release --locked
"$SCOOP_HBS_BIN" build . --release --locked
mkdir -p target/bin
"$SCOOP_HBS_BIN" build cli --release --locked -o target/bin/scoop-handlebars
"$SCOOP_HBS_BIN" run examples/basic --release --locked
python3 scripts/test_cli.py target/bin/scoop-handlebars
