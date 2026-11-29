#!/usr/bin/env bash

: "${TB_DIR:?Execute via run_first.sh}"
: "${DESIGNS:?Execute via run_first.sh}"
: "${LIB:?Execute via run_first.sh}"
: "${NETLIST:?Execute via run_first.sh}"
: "${VERILOG_MODEL:?Execute via run_first.sh}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

for f in "${NETLIST}" "${VERILOG_MODEL}"; do
    if [[ ! -f "${f}" ]]; then
        echo "ERRO: arquivo nao encontrado: ${f}" >&2
        exit 1
    fi
done

# Uma pasta de trabalho por tecnologia (xcelium.d, xrun.log, xrun.history)
WORK="${SCRIPT_DIR}/${LIB}"
mkdir -p "${WORK}"
cd "${WORK}"

echo "===================================="
echo "Simulacao pos-sintese com Xcelium - biblioteca ${LIB}nm"
echo "Netlist: ${NETLIST}"
echo "===================================="

xrun -64bit -sv -clean \
    -top ${DESIGNS}_tb \
    "${TB_DIR}/${DESIGNS}_tb.sv" \
    "${NETLIST}" \
    "${VERILOG_MODEL}"