#!/usr/bin/env bash
set -euo pipefail
source "$(dirname -- "${BASH_SOURCE[0]}")/env.sh"
cd "$cad_root"
sha256sum --quiet -c references/upstream-skills.sha256
version="$("$cad_root/.venv/bin/cad" --version)"
[[ "$version" =~ (^|[[:space:]])0\.11\.19$ ]] || {
    printf '预检失败，要求 cad 0.11.19，实际为 %s\n' "$version" >&2
    exit 1
}
printf '%s\n' "$version"
"$cad_root/.venv/bin/python" -c 'import build123d, OCP; from importlib.metadata import version; print("build123d", version("build123d"), "OCP", version("cadquery-ocp-novtk"))'
