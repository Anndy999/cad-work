# Source this file from Bash to activate the project CAD runtime.
cad_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
export PATH="$cad_root/.venv/bin:$PATH"
export UV_CACHE_DIR="$cad_root/.cache/uv"
export UV_NO_BUILD=1
export XDG_CACHE_HOME="$cad_root/.cache/xdg"
export MPLCONFIGDIR="$cad_root/.cache/matplotlib"
export CAD_STATE_DIR="$cad_root/.cache/cad/state"
export CAD_CACHE_DIR="$cad_root/.cache/cad/cache"
export CAD_ENGINE_DIR="$cad_root/.cache/cad/engine"
export CAD_TELEMETRY=0 CAD_UPDATE_CHECK=0
