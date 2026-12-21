#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/meongnium/antigravity-themes.git"
DEST_DIR="${HOME}/.gemini/config/plugins"
TMP_DIR=""

cleanup() {
  if [[ -n "${TMP_DIR}" && -d "${TMP_DIR}" ]]; then
    rm -rf "${TMP_DIR}"
  fi
}
trap cleanup EXIT

# Use local repo if run from a clone; otherwise shallow-clone into temp dir
SCRIPT_SOURCE="${BASH_SOURCE[0]:-}"
if [[ -n "${SCRIPT_SOURCE}" && -f "${SCRIPT_SOURCE}" ]]; then
  BASE_DIR="$(cd "$(dirname "${SCRIPT_SOURCE}")" && pwd)"
else
  BASE_DIR=""
fi

if [[ -n "${BASE_DIR}" && -d "${BASE_DIR}/plugins" ]]; then
  SRC_PLUGINS="${BASE_DIR}/plugins"
else
  command -v git >/dev/null 2>&1 || { echo "Error: git is required."; exit 1; }
  TMP_DIR="$(mktemp -d)"
  echo "Cloning antigravity-themes..."
  git clone --depth 1 --quiet "${REPO_URL}" "${TMP_DIR}/repo"
  SRC_PLUGINS="${TMP_DIR}/repo/plugins"
fi

# Collect available themes
mapfile -t AVAILABLE < <(find "${SRC_PLUGINS}" -mindepth 1 -maxdepth 1 -type d -exec basename {} \; | sort)

if [[ "${1:-}" == "--list" || "${1:-}" == "-l" ]]; then
  echo "Available themes:"
  for t in "${AVAILABLE[@]}"; do
    echo "  - ${t}"
  done
  exit 0
fi

if [[ $# -gt 0 ]]; then
  TARGETS=("$@")
else
  TARGETS=("${AVAILABLE[@]}")
fi

mkdir -p "${DEST_DIR}"

for name in "${TARGETS[@]}"; do
  if [[ ! -d "${SRC_PLUGINS}/${name}" ]]; then
    echo "Skipping unknown theme '${name}'. Available: ${AVAILABLE[*]}"
    continue
  fi
  rm -rf "${DEST_DIR}/${name}"
  cp -R "${SRC_PLUGINS}/${name}" "${DEST_DIR}/${name}"
  echo "Installed: ${name} -> ${DEST_DIR}/${name}"
done

# Friendly prerequisite hints (non-fatal)
if ! command -v node >/dev/null 2>&1; then
  echo ""
  echo "Hint: Node.js >= 18 is recommended for the interactive control panel & auto-rotate."
fi
if ! command -v crontab >/dev/null 2>&1; then
  echo "Hint: Install cron if you want auto-rotate:"
  echo "  Ubuntu/Debian:      sudo apt install -y cron && sudo systemctl enable --now cron"
  echo "  Oracle Linux/RHEL:  sudo dnf install -y cronie && sudo systemctl enable --now crond"
fi

echo ""
echo "Done! Next steps in Antigravity:"
echo "  1. Open Settings > Appearance > Preset (or Plugins -> <theme>) and click Apply."
echo "  2. If the control panel does not appear immediately, restart Antigravity once."
