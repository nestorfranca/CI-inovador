#!/bin/bash
source /Tools/cadence-scripts/cds.sh
export DESIGNS=somador USER=aluno COURSE=
export PROJECT_DIR=/home/aluno/Documents/Anderson/projeto_fisico/labs/lab01/somador
export BACKEND_DIR=${PROJECT_DIR}/backend
export TECH_DIR=/Tools/PDK/gpdk045_v_6_0
export LIB_DIR=${TECH_DIR}/gsclib045_all_v4_4/gsclib045_lvt/timing
export LEF_DIR=${TECH_DIR}/gsclib045_all_v4_4/gsclib045_lvt/lef
export HDL_NAME=somador RTL_FILES="somador.vhd"
export MAIN_CLOCK_NAME=clk MAIN_RST_NAME=rst_n
export BEST_LIB_OPERATING_CONDITION=PVT_1P32V_0C WORST_LIB_OPERATING_CONDITION=PVT_0P9V_125C
export period_clk=${PERIOD:-100.0} clk_uncertainty=0.05 clk_latency=0.10 in_delay=0.30 out_delay=0.30 out_load=0.045
export slew="146 164 264 252" slew_min_rise=0.146 slew_min_fall=0.164 slew_max_rise=0.264 slew_max_fall=0.252
export WORST_LIST="${LIB_DIR}/slow_vdd1v0_basicCells_lvt.lib" BEST_LIST="${LIB_DIR}/fast_vdd1v2_basicCells_lvt.lib"
export LEF_LIST="/Tools/PDK/gpdk045_v_6_0/gsclib045_all_v4_4/gsclib045_tech/lef/gsclib045_tech.lef ${LEF_DIR}/gsclib045_lvt_macro.lef"
export WORST_CAP_LIST="/Tools/PDK/gpdk045_v_6_0/soce/gpdk045.basic.CapTbl"
export QRC_LIST="/Tools/PDK/gpdk045_v_6_0/qrc/rcworst/qrcTechFile"
export CAP_MAX="${WORST_CAP_LIST}" CAP_MIN="${WORST_CAP_LIST}" NET_ZERO=VSS NET_ONE=VDD
export BUFFERS_CTS="CLKBUFX20" INVERTERS_CTS="INVX20"
export LEFT_CORE_PINS="" TOP_CORE_PINS="" RIGHT_CORE_PINS="" BOTTOM_CORE_PINS=""
cd ${PROJECT_DIR}/backend/synthesis/work
genus -lic_startup Genus_Synthesis -log genus -overwrite -files ${PROJECT_DIR}/backend/synthesis/scripts/somador_batch.tcl
