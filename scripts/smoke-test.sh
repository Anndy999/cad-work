#!/usr/bin/env bash
set -euo pipefail
source "$(dirname -- "${BASH_SOURCE[0]}")/env.sh"
cd "$cad_root"
scripts/preflight.sh
cad server start
cad server status

build() {
    cad run "$1" | sed '/^[[:space:]]*view:/d' | tee "$2"
}

build src/plate.py .cache/plate-build.log
id="$(awk '$1 == "id:" {print $2}' .cache/plate-build.log)"
cad model inspect "$id" > .cache/plate-inspect.txt
cad model export "$id" exports/plate.step exports/plate.stl exports/plate.3mf exports/plate.glb
cad model dfm "$id" --process cnc --material aluminum --tools 3,6,10

build src/plate_profile.py .cache/profile-build.log
profile_id="$(awk '$1 == "id:" {print $2}' .cache/profile-build.log)"
cad model export "$profile_id" exports/plate.dxf
build src/plate_drawing.py .cache/drawing-build.log

if [[ "${1:-}" == "--png" ]]; then
    cad model snapshot "$id" exports/plate.png
fi
build_args=(tests/check_plate.py)
if [[ "${1:-}" == "--png" ]]; then
    build_args+=(--png)
fi
cad run "${build_args[@]}" | sed '/^[[:space:]]*view:/d'
if command -v pdfinfo >/dev/null; then
    pdfinfo exports/plate.pdf | awk '/^Pages:/ {print; found=($2 == 1)} END {exit !found}'
fi
