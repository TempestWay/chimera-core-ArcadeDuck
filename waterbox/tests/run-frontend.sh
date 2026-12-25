#!/usr/bin/env bash
# Smoke test with a local Tekken 2 set. No ROMs enter the package.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
runner="$1"
package="$2"
roms="$3"
work="$here/work"
mkdir -p "$work"
python3 "$here/make-project.py" "$package" "$work/tekken2.chimeraProject" 1200 \
  "--arcadedb=$here/../../extern/arcadeduck/data/resources/arcadedb.yaml" \
  --set=machine=namco_system11 "--firmware=namcoc76.zip=$roms/namcoc76.zip" \
  "--press=700:6:P1 Coin" "--press=860:6:P1 Start" "romset=$roms/tekken2.zip"
"$runner" --project "$work/tekken2.chimeraProject" "$package" --files "$roms" \
  --firmware "namcoc76.zip=$roms/namcoc76.zip" --frames 1200 \
  --screenshot "1199=$work/tekken2.png" --meta "$work/tekken2.txt"
