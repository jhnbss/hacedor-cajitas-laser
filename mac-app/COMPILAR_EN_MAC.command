#!/bin/bash
set -e
cd "$(dirname "$0")"

echo "============================================================"
echo "  Hacedor de Cajitas Láser — Compilador de App para Mac (.dmg)"
echo "============================================================"
echo ""

if ! command -v node >/dev/null 2>&1; then
  echo "ERROR: No se encontró Node.js en tu Mac."
  echo "Descárgalo gratis (versión LTS) desde: https://nodejs.org"
  echo "Instálalo y vuelve a hacer doble clic en este archivo."
  read -p "Pulsa Enter para cerrar..."
  exit 1
fi

echo "1/2 Instalando dependencias de Electron (solo la primera vez)..."
npm install

echo ""
echo "2/2 Compilando instalador .dmg para Mac..."
ARCH="$(uname -m)"
if [ "$ARCH" = "arm64" ]; then
  npm run build:mac:arm64
else
  npm run build:mac
fi

echo ""
echo "¡LISTO! Tu instalador .dmg se guardó en la carpeta: $(pwd)/dist"
open "$(pwd)/dist"
read -p "Pulsa Enter para cerrar..."
