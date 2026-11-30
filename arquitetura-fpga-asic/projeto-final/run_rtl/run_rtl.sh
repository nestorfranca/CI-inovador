#!/usr/bin/env bash
# Uso: bash run_rtl/run_rtl.sh

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="${PROJECT_DIR:-$(dirname "${SCRIPT_DIR}")}"
SOURCE_DIR="${SOURCE_DIR:-${PROJECT_DIR}/source}"
TB_DIR="${TB_DIR:-${PROJECT_DIR}/tb}"
DESIGNS="${DESIGNS:-ula}"

cd "${SCRIPT_DIR}"

echo "===================================="
echo "Simulacao RTL com Xcelium"
echo "===================================="

xrun -64bit -sv -clean -access +r \
    -top ${DESIGNS}_tb \
    "${TB_DIR}/${DESIGNS}_tb.sv" \
    "${SOURCE_DIR}/${DESIGNS}.sv"