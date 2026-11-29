#-----------------------------------------------------------------------------
# Carrega variaveis e caminhos (arquivos na mesma pasta deste script)
#-----------------------------------------------------------------------------
set SCRIPT_HOME [file dirname [file normalize [info script]]]
source ${SCRIPT_HOME}/cfg/variables.tcl
source ${SCRIPT_HOME}/cfg/path.tcl

puts "===================================="
puts "Sintese do design: ${HDL_NAME}"
puts "Tecnologia: ${TECH}nm"
puts "Biblioteca: ${LIB_FILE}"
puts "===================================="

#-----------------------------------------------------------------------------
# Biblioteca (.lib) e RTL
#-----------------------------------------------------------------------------
set_db init_hdl_search_path ${SOURCE_DIR}
set_db library ${LIB_FILE}

read_hdl -language sv ${RTL_PATHS}

#-----------------------------------------------------------------------------
# Elaboracao e checagens
#-----------------------------------------------------------------------------
elaborate ${HDL_NAME}
set_top_module ${HDL_NAME}
check_design -unresolved ${HDL_NAME}
check_library
report_timing -lint

#-----------------------------------------------------------------------------
# Sintese
#-----------------------------------------------------------------------------
syn_generic ${HDL_NAME}
syn_map ${HDL_NAME}
syn_opt ${HDL_NAME}

#-----------------------------------------------------------------------------
# Relatorios
#-----------------------------------------------------------------------------
report_area   > ${AREA_RPT}
report_power  > ${POWER_RPT}
report_gates  > ${GATES_RPT}
report_qor    > ${QOR_RPT}
report_timing -unconstrained > ${TIMING_RPT}

#-----------------------------------------------------------------------------
# Saidas
#-----------------------------------------------------------------------------
write_hdl ${HDL_NAME} > ${NETLIST_FILE}
write_sdc ${HDL_NAME} > ${TECH_OUT_DIR}/${HDL_NAME}.sdc

puts "===================================="
puts "Sintese finalizada"
puts "Netlist   : ${NETLIST_FILE}"
puts "Relatorios: ${TECH_RPT_DIR}"
puts "===================================="

exit