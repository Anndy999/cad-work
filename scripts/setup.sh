#!/usr/bin/env bash
set -euo pipefail

cd -P -- "${BASH_SOURCE[0]%/*}/.."
cad_root="$PWD"

# Ignore this project's executables even if the calling shell activated it.
IFS=: read -r -a path_entries <<< "$PATH"
trusted_path=
for entry in "${path_entries[@]}"; do
    [[ "$entry" == /* && "$entry" != "$cad_root/.venv/bin" ]] || continue
    trusted_path="${trusted_path:+$trusted_path:}$entry"
done
export PATH="$trusted_path"

uv_path="$(type -P uv)" || {
    printf '%s\n' '缺少可用的系统 uv。' >&2
    exit 1
}
for path in .venv .cache .cache/uv; do
    if [[ -L "$path" ]]; then
        printf '拒绝使用符号链接作为安装目录：%s\n' "$path" >&2
        exit 1
    fi
done

export UV_PROJECT_ENVIRONMENT="$cad_root/.venv"
export UV_CACHE_DIR="$cad_root/.cache/uv"
"$uv_path" --no-config sync --locked --no-build --no-python-downloads
bash scripts/preflight.sh
