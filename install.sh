#!/usr/bin/env bash
set -euo pipefail

# Portable installer for Antigravity global GEMINI.md and core skills (Linux / macOS).
# Preserves host-specific skills (e.g., autonomous-research-gate) and ~/.agents/hooks.json.

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MODE="copy"
DRY_RUN=0

usage() {
  cat <<'EOF'
Usage: ./install.sh [--mode copy|symlink] [--dry-run]

Options:
  --mode copy     Copy GEMINI.md and skills/* into ~/.gemini and ~/.agents/skills (default).
  --mode symlink  Symlink GEMINI.md and each skill directory back to this repo (live sync).
  --dry-run       Print planned actions without modifying any files.
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --mode)
      MODE="${2:-}"
      shift 2
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [[ "${MODE}" != "copy" && "${MODE}" != "symlink" ]]; then
  echo "Invalid --mode '${MODE}'; expected 'copy' or 'symlink'." >&2
  exit 1
fi

GEMINI_DIR="${HOME}/.gemini"
SKILLS_DIR="${HOME}/.agents/skills"
TARGET_GEMINI="${GEMINI_DIR}/GEMINI.md"
TS="$(date +%Y%m%d_%H%M%S)"

run_cmd() {
  if [[ "${DRY_RUN}" -eq 1 ]]; then
    echo "[dry-run] $*"
  else
    "$@"
  fi
}

run_cmd mkdir -p "${GEMINI_DIR}" "${SKILLS_DIR}"

# Backup existing GEMINI.md if it exists and is not already identical/linked to this repo
if [[ -e "${TARGET_GEMINI}" || -L "${TARGET_GEMINI}" ]]; then
  need_backup=1
  if [[ -L "${TARGET_GEMINI}" && "$(readlink "${TARGET_GEMINI}")" == "${REPO_DIR}/GEMINI.md" ]]; then
    need_backup=0
  elif [[ -f "${TARGET_GEMINI}" ]] && cmp -s "${TARGET_GEMINI}" "${REPO_DIR}/GEMINI.md"; then
    need_backup=0
  fi
  if [[ "${need_backup}" -eq 1 ]]; then
    run_cmd cp -L "${TARGET_GEMINI}" "${TARGET_GEMINI}.bak.${TS}"
    echo "[backup] ${TARGET_GEMINI}.bak.${TS}"
  fi
fi

if [[ "${MODE}" == "symlink" ]]; then
  run_cmd rm -f "${TARGET_GEMINI}"
  run_cmd ln -s "${REPO_DIR}/GEMINI.md" "${TARGET_GEMINI}"
else
  run_cmd rm -f "${TARGET_GEMINI}"
  run_cmd cp "${REPO_DIR}/GEMINI.md" "${TARGET_GEMINI}"
fi
echo "[installed] ${TARGET_GEMINI} (${MODE})"

for src in "${REPO_DIR}"/skills/*; do
  [[ -d "${src}" ]] || continue
  name="$(basename "${src}")"
  dest="${SKILLS_DIR}/${name}"
  if [[ "${MODE}" == "symlink" ]]; then
    run_cmd rm -rf "${dest}"
    run_cmd ln -s "${src}" "${dest}"
  else
    run_cmd rm -rf "${dest}"
    run_cmd cp -R "${src}" "${dest}"
  fi
  echo "[installed] ${dest} (${MODE})"
done

echo "Done. Open a new Antigravity session to load the updated GEMINI.md and skills."
