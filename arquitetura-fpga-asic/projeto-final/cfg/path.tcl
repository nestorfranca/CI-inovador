#-----------------------------------------------------------------------------
# Diretorios por tecnologia (evita uma sintese sobrescrever a outra)
#-----------------------------------------------------------------------------
set TECH_OUT_DIR  ${OUTPUT_DIR}/${TECH}
set TECH_RPT_DIR  ${REPORT_DIR}/${TECH}
set TECH_WORK_DIR ${WORK_DIR}/${TECH}

file mkdir ${TECH_OUT_DIR} ${TECH_RPT_DIR} ${TECH_WORK_DIR}

#-----------------------------------------------------------------------------
# Arquivos de saida
#-----------------------------------------------------------------------------
set NETLIST_FILE  ${TECH_OUT_DIR}/${HDL_NAME}.v
set AREA_RPT      ${TECH_RPT_DIR}/${HDL_NAME}_area.rpt
set POWER_RPT     ${TECH_RPT_DIR}/${HDL_NAME}_power.rpt
set TIMING_RPT    ${TECH_RPT_DIR}/${HDL_NAME}_timing.rpt
set GATES_RPT     ${TECH_RPT_DIR}/${HDL_NAME}_gates.rpt
set QOR_RPT       ${TECH_RPT_DIR}/${HDL_NAME}_qor.rpt

#-----------------------------------------------------------------------------
# Arquivos RTL (RTL_FILES pode ter varios nomes separados por espaco)
#-----------------------------------------------------------------------------
set RTL_PATHS {}
foreach f ${RTL_FILES} {
    lappend RTL_PATHS ${SOURCE_DIR}/[file tail $f]
}

#-----------------------------------------------------------------------------
# Biblioteca da tecnologia (Liberty .lib, usado pelo Genus)
#-----------------------------------------------------------------------------
set LIB_FILE ${LIBRARY}

foreach f [concat $RTL_PATHS [list $LIB_FILE]] {
    if {![file exists $f]} {
        puts "ERRO: arquivo nao encontrado: $f"
        exit 1
    }
}

puts "Tecnologia : ${TECH}"
puts "Biblioteca : ${LIB_FILE}"
puts "Netlist    : ${NETLIST_FILE}"