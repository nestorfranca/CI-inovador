#!/usr/bin/env bash
set -e

declare -A liberty   # .lib (Liberty): usado pelo Genus
declare -A verilog   # .v (modelo das celulas): usado pelo Xcelium

export DESIGNS="ula"
export PROJECT_DIR=$(pwd)
export HDL_NAME=${DESIGNS}
export RTL_FILES="${DESIGNS}.sv"

export LIB_DIR=${PROJECT_DIR}/library
export REPORT_DIR=${PROJECT_DIR}/reports
export OUTPUT_DIR=${PROJECT_DIR}/outputs
export RTL_DIR=${PROJECT_DIR}/run_rtl
export SYNTHESIS_DIR=${PROJECT_DIR}/run_synt
export WORK_DIR=${PROJECT_DIR}/work

export SOURCE_DIR=${PROJECT_DIR}/source
export TB_DIR=${PROJECT_DIR}/tb

cd ${RTL_DIR}
bash run_rtl.sh

liberty["045"]="gscl45nm.lib"
verilog["045"]="gscl45nm.v"

liberty["180"]="gscl180nm.lib"
verilog["180"]="gscl180nm.v"

for key in "${!liberty[@]}"; do
    echo "Running for library: $key"
    export LIB="$key"
    export LIBRARY="${LIB_DIR}/${key}/${liberty[$key]}"
    export VERILOG_MODEL="${LIB_DIR}/${key}/${verilog[$key]}"
    export NETLIST=${OUTPUT_DIR}/${key}/${DESIGNS}.v

    mkdir -p ${OUTPUT_DIR}/${key}
    mkdir -p ${REPORT_DIR}/${key}
    mkdir -p ${WORK_DIR}/${key}

    cd ${WORK_DIR}/${key}
    rm -f "${NETLIST}"
    genus -abort_on_error -lic_startup Genus_Synthesis -lic_startup_options Genus_Physical_Opt -log genus -overwrite -files ${PROJECT_DIR}/${DESIGNS}.tcl

    cd ${SYNTHESIS_DIR}
    bash run_post_synth.sh
done