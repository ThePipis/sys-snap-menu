#!/usr/bin/env bash
set -euo pipefail

BIN_DIR="/usr/local/bin"

echo "== Eliminando binarios..."
sudo rm -f \
  "${BIN_DIR}/sys-menu" \
  "${BIN_DIR}/sys-commit" \
  "${BIN_DIR}/sys-reset" \
  "${BIN_DIR}/sys-accept"

echo "== OK"
