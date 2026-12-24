#!/usr/bin/env bash
# Comprueba que cada página HTML conserve el crédito visible a HTML Codex
# que exige la licencia CC BY 4.0 de la plantilla KOPPEE (ver LICENSE.txt).
# Uso: bash scripts/verificar-credito.sh   (sale con 1 si falta en alguna página)
set -u
cd "$(dirname "$0")/.."
fallos=0
for f in *.html; do
  if grep -q 'href="https://htmlcodex.com"' "$f" && grep -q '>HTML Codex</a>' "$f"; then
    echo "OK     $f"
  else
    echo "FALTA  $f"; fallos=$((fallos+1))
  fi
done
[ -f LICENSE.txt ] || { echo "FALTA  LICENSE.txt"; fallos=$((fallos+1)); }
[ "$fallos" -eq 0 ] && echo "Crédito presente en todas las páginas." || echo "$fallos problema(s)."
exit $([ "$fallos" -eq 0 ] && echo 0 || echo 1)
