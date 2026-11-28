#!/usr/bin/env bash
set -euo pipefail
source "$(dirname -- "${BASH_SOURCE[0]}")/env.sh"
cd "$cad_root"
uv sync --locked --no-build
scripts/preflight.sh
