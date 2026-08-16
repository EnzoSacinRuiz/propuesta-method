#!/usr/bin/env bash
# Falla si aparece en el repo algun termino que no debe hacerse publico.
# Corre antes de cada commit. Sin argumentos.
#
# Los terminos NO viven en este archivo: viven en .terminos-privados, que esta
# en .gitignore y nunca se publica. La razon es directa — una lista de nombres
# de clientes dentro de un script versionado publica exactamente lo que el
# script existe para proteger.
#
# Formato de .terminos-privados: un termino por linea, sin comas ni comillas.
# Las lineas vacias y las que empiezan con # se ignoran.
set -uo pipefail

LISTA=".terminos-privados"

if [ ! -f "$LISTA" ]; then
  echo "AVISO — no existe $LISTA, no hay nada que verificar."
  echo "Crea el archivo con un termino por linea (nombres de clientes, marcas"
  echo "propias, proyectos internos) para que este chequeo proteja algo."
  exit 0
fi

TERMINOS=$(grep -vE '^\s*(#|$)' "$LISTA" | paste -sd '|' -)

if [ -z "$TERMINOS" ]; then
  echo "AVISO — $LISTA esta vacio, no hay nada que verificar."
  exit 0
fi

hits=$(grep -rniE "$TERMINOS" . \
  --exclude-dir=.git \
  --exclude="$LISTA" \
  --exclude='check-anonimizacion.sh' || true)

if [ -n "$hits" ]; then
  echo "FALLO — terminos privados encontrados:"
  echo "$hits"
  exit 1
fi

echo "OK — sin terminos privados"
