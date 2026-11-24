#!/usr/bin/env bash
# Run the application's configured gate from its independent checkout.
set -euo pipefail

SDD_WORKSPACE_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
SDD_PROJECT_ROOT="$SDD_WORKSPACE_ROOT/project"

if [[ ! -d "$SDD_PROJECT_ROOT" || ! -e "$SDD_PROJECT_ROOT/.git" ]]; then
  echo "ci: initialize the independent project/ checkout first." >&2
  exit 1
fi
actual_root="$(git -C "$SDD_PROJECT_ROOT" rev-parse --show-toplevel)"
if [[ "$(cd -- "$actual_root" && pwd -P)" != "$SDD_PROJECT_ROOT" ]]; then
  echo "ci: project/ must be an independent Git checkout." >&2
  exit 1
fi
if [[ ! -f "$SDD_PROJECT_ROOT/scripts/ci.sh" ]]; then
  echo "ci: project/scripts/ci.sh is missing." >&2
  exit 1
fi

cd -- "$SDD_PROJECT_ROOT"
exec bash scripts/ci.sh "$@"
