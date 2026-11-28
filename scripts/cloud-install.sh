#!/usr/bin/env bash
set -euo pipefail

# The first CAD workspace commit identifies the dedicated repository.
cad_workspace_base=f42e2791978fe6d6b1610fd9f016127d9b643025
is_cad_workspace() {
    [[ -f "$1/scripts/setup.sh" && -f "$1/uv.lock" ]] &&
        git -C "$1" merge-base --is-ancestor "$cad_workspace_base" HEAD 2>/dev/null
}

if [[ -n "${CAD_WORKSPACE_ROOT:-}" ]]; then
    candidate="$CAD_WORKSPACE_ROOT"
elif is_cad_workspace "$PWD"; then
    candidate="$PWD"
else
    candidates=()
    for directory in /workspace/*; do
        if is_cad_workspace "$directory"; then
            candidates+=("$directory")
        fi
    done
    if (( ${#candidates[@]} != 1 )); then
        printf '%s\n' '需要且只能定位到一个 CAD checkout。请关联专用仓库，或用 CAD_WORKSPACE_ROOT 指定目录。' >&2
        exit 1
    fi
    candidate="${candidates[0]}"
fi

if ! is_cad_workspace "$candidate"; then
    printf '%s\n' '指定目录不是可识别的 CAD checkout。请恢复具有完整 CAD 历史的 checkout。' >&2
    exit 1
fi
cd -P -- "$candidate"
bash scripts/setup.sh
