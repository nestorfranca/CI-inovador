#!/usr/bin/env bash
# Uso: bash run_synt/run_post_synth.sh <045|180>

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="${PROJECT_DIR:-$(dirname "${SCRIPT_DIR}")}"
TB_DIR="${TB_DIR:-${PROJECT_DIR}/tb}"
OUTPUT_DIR="${OUTPUT_DIR:-${PROJECT_DIR}/outputs}"
LIB_DIR="${LIB_DIR:-${PROJECT_DIR}/library}"
DESIGNS="${DESIGNS:-ula}"

TECH="${1:-}"
if [[ -z "${TECH}" ]]; then
    echo "Uso: bash run_synt/run_post_synth.sh <045|180>" >&2
    exit 1
fi

NETLIST="${OUTPUT_DIR}/${TECH}/${DESIGNS}.v"

# Modelo Verilog das celulas: unico .v dentro de library/<tecnologia>/
shopt -s nullglob
models=("${LIB_DIR}/${TECH}"/*.v)
shopt -u nullglob
if [[ ${#models[@]} -ne 1 ]]; then
    echo "ERRO: esperado 1 arquivo .v em ${LIB_DIR}/${TECH}, encontrei ${#models[@]}" >&2
    exit 1
fi
VERILOG_MODEL="${models[0]}"

if [[ ! -f "${NETLIST}" ]]; then
    echo "ERRO: netlist nao encontrada: ${NETLIST}. Rode a sintese antes." >&2
    exit 1
fi

# Uma pasta de trabalho por tecnologia (xcelium.d, xrun.log, xrun.history)
mkdir -p "${SCRIPT_DIR}/${TECH}"
cd "${SCRIPT_DIR}/${TECH}"

echo "===================================="
echo "Simulacao pos-sintese com Xcelium - biblioteca ${TECH}nm"
echo "Netlist: ${NETLIST}"
echo "===================================="

xrun -64bit -sv -clean -access +r \
    -top ${DESIGNS}_tb \
    "${TB_DIR}/${DESIGNS}_tb.sv" \
    "${NETLIST}" \
    "${VERILOG_MODEL}"