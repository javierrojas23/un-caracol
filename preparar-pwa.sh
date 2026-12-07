#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
IMAGE_URL="https://i.postimg.cc/503Ntbwc/caracol-oton-al.png"
IMAGE_PATH="$ROOT/caracol-oton-al.png"
HTML_PATH="$ROOT/index.html"

echo "Preparando la copia local de Un Caracol PWA..."

curl --fail --location --retry 3 --retry-delay 2 "$IMAGE_URL" --output "$IMAGE_PATH"

python3 - "$HTML_PATH" <<'PY'
from pathlib import Path
import sys

path = Path(sys.argv[1])
html = path.read_text(encoding="utf-8")
remote = "https://i.postimg.cc/503Ntbwc/caracol-oton-al.png"
local = "./caracol-oton-al.png"

if remote in html:
    html = html.replace(remote, local)
    path.write_text(html, encoding="utf-8")
elif local not in html:
    raise SystemExit("No se encontró la referencia de la mascota que se esperaba preparar.")

print("Mascota disponible localmente y referencia actualizada.")
PY

echo
echo "Preparación terminada."
echo "Ahora ejecuta: python3 -m http.server 8000"
echo "Luego abre: http://localhost:8000"
