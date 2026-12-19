#!/usr/bin/env bash
set -euo pipefail

UUID="daynight-theme-sync@phenrique-coder"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APP_DIR="${SCRIPT_DIR}/files/${UUID}"
DIST_DIR="${SCRIPT_DIR}/dist"

VERSION="$(python3 -c "import json; print(json.load(open('${APP_DIR}/metadata.json'))['version'])")"
ZIP_PATH="${DIST_DIR}/${UUID}-v${VERSION}.zip"

echo "Validating metadata.json and settings-schema.json..."
python3 -m json.tool "${APP_DIR}/metadata.json" > /dev/null
python3 -m json.tool "${APP_DIR}/settings-schema.json" > /dev/null

if command -v cjs >/dev/null 2>&1; then
    echo "Validating JavaScript syntax with cjs..."
    cjs -c "
const Gio = imports.gi.Gio;
const base = '${APP_DIR}';
for (const f of ['applet.js', 'lib/themeManager.js', 'lib/wallpaperManager.js', 'lib/appSync.js', 'lib/brightnessManager.js', 'lib/automationManager.js', 'lib/transitionManager.js']) {
    const [, bytes] = Gio.File.new_for_path(base + '/' + f).load_contents(null);
    new Function(new TextDecoder('utf-8').decode(bytes));
}
"
fi

mkdir -p "${DIST_DIR}"
rm -f "${ZIP_PATH}"

(
    cd "${SCRIPT_DIR}/files"
    zip -r "${ZIP_PATH}" "${UUID}" -x "*/.git/*" "*/__pycache__/*" "*.swp"
)

echo "Created package: ${ZIP_PATH}"
