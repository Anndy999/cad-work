#!/usr/bin/env bash
set -euo pipefail
cd -P -- "${BASH_SOURCE[0]%/*}/.."
sha256sum --quiet -c references/upstream-skills.sha256
export CAD_TELEMETRY=0 CAD_UPDATE_CHECK=0
version="$("$PWD/.venv/bin/cad" --version)"
[[ "$version" =~ (^|[[:space:]])0\.11\.19$ ]] || {
    printf '预检失败，要求 cad 0.11.19，实际为 %s\n' "$version" >&2
    exit 1
}
printf '%s\n' "$version"
"$PWD/.venv/bin/python" -I -c 'import build123d, OCP; from importlib.metadata import version; print("build123d", version("build123d"), "OCP", version("cadquery-ocp-novtk"))'
