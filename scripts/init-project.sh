#!/usr/bin/env bash
# Initialize an independent application checkout and copy missing starter files.
set -euo pipefail

SDD_WORKSPACE_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
SDD_PROJECT_ROOT="$SDD_WORKSPACE_ROOT/project"

if [[ -e "$SDD_PROJECT_ROOT" && ! -d "$SDD_PROJECT_ROOT" ]]; then
  echo "init-project: project/ must be a directory." >&2
  exit 1
fi
mkdir -p -- "$SDD_PROJECT_ROOT"

if [[ -e "$SDD_PROJECT_ROOT/.git" ]]; then
  actual_root="$(git -C "$SDD_PROJECT_ROOT" rev-parse --show-toplevel)"
  if [[ "$(cd -- "$actual_root" && pwd -P)" != "$SDD_PROJECT_ROOT" ]]; then
    echo "init-project: project/ must be an independent Git checkout." >&2
    exit 1
  fi
else
  git -C "$SDD_PROJECT_ROOT" init --initial-branch=main
fi

python3 - "$SDD_WORKSPACE_ROOT" <<'PY'
from pathlib import Path
import shutil
import sys

workspace = Path(sys.argv[1])
template = workspace / "sdd/templates/project"
project = workspace / "project"

for source in sorted(template.rglob("*")):
    target = project / source.relative_to(template)
    if source.is_dir():
        target.mkdir(parents=True, exist_ok=True)
    elif not target.exists() and not target.is_symlink():
        shutil.copy2(source, target)

workspace_map = workspace / "sdd/workspace.md"
if not workspace_map.exists() and not workspace_map.is_symlink():
    shutil.copy2(workspace / "sdd/templates/workspace.md", workspace_map)

print("Application checkout initialized; existing files preserved. No commits or remotes created.")
PY
