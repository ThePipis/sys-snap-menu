#!/usr/bin/env bash
set -euo pipefail

BIN_DIR="/usr/local/bin"
SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/scripts"

need(){ command -v "$1" >/dev/null 2>&1 || { echo "FALTA: $1"; exit 1; }; }

echo "== Verificando requisitos..."
need bash
need sudo
need lvs
need vgs
need lvcreate
need lvremove

echo "== Instalando scripts en ${BIN_DIR}..."
sudo install -o root -g root -m 755 "${SRC_DIR}/sys-menu"   "${BIN_DIR}/sys-menu"
sudo install -o root -g root -m 755 "${SRC_DIR}/sys-commit" "${BIN_DIR}/sys-commit"
sudo install -o root -g root -m 755 "${SRC_DIR}/sys-reset"  "${BIN_DIR}/sys-reset"
sudo install -o root -g root -m 755 "${SRC_DIR}/sys-accept" "${BIN_DIR}/sys-accept"

echo "== OK"
echo "Prueba: sudo sys-menu"
