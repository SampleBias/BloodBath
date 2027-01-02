#!/usr/bin/env sh
set -eu

INSTALL_DIR="${BLOODBATH_INSTALL_DIR:-$HOME/.local/bin}"
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"

if ! command -v blood >/dev/null 2>&1; then
    echo "error: 'blood' toolchain not found on PATH. Install Blood first (https://github.com/anomalyco/blood)." >&2
    exit 1
fi

cd "$SCRIPT_DIR"
echo "Fetching locked dependencies and verifying Blood Bath..."
blood pkg fetch
blood check
blood test

echo "Building release binary..."
mkdir -p "$INSTALL_DIR"
blood build --release -o "$INSTALL_DIR/bloodbath"
chmod +x "$INSTALL_DIR/bloodbath"

echo "Installed bloodbath to $INSTALL_DIR/bloodbath"
"$INSTALL_DIR/bloodbath" --version
