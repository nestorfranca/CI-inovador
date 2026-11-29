#!/bin/bash

: "${TB_DIR:?Execute via run_first.sh}"
: "${SOURCE_DIR:?Execute via run_first.sh}"
: "${DESIGNS:?Execute via run_first.sh}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "${SCRIPT_DIR}"

echo "===================================="
echo "Simulacao RTL com Xcelium usando a bilbioteca de ${key}nm"
echo "===================================="

xrun -64bit -sv  -clean\
    -top ${DESIGNS}_tb \
    ${TB_DIR}/${DESIGNS}_tb.sv \
    ${SOURCE_DIR}/${DESIGNS}.sv
