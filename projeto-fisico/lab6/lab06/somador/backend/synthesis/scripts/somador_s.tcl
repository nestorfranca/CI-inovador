# Last update: 2026/04/12

get_db design_power_effort
set_db design_power_effort high

get_db opt_leakage_to_dynamic_ratio
set_db opt_leakage_to_dynamic_ratio 1

#-----------------------------------------------------------------------------
# General Comments
#-----------------------------------------------------------------------------
puts "  "
puts "  "
puts "  "
puts "  "

#-----------------------------------------------------------------------------
# Load vriables set in run_first.tcl
#-----------------------------------------------------------------------------
source ../../synthesis/scripts/common/variables.tcl

#-----------------------------------------------------------------------------
# Load Path File
#-----------------------------------------------------------------------------
source ${PROJECT_DIR}/backend/synthesis/scripts/common/path.tcl

#-----------------------------------------------------------------------------
# Load Tech File
#-----------------------------------------------------------------------------
source ${SCRIPT_DIR}/common/tech.tcl
#set_db [get_db library_domain *best] .default true

#-----------------------------------------------------------------------------
# Analyze RTL source (manually set; file_list.tcl is not covered in ELC1054)
#-----------------------------------------------------------------------------
set_db init_hdl_search_path "${DEV_DIR} ${FRONTEND_DIR}"
read_hdl -language vhdl $RTL_FILES

#-----------------------------------------------------------------------------
# Elaborate Design
#-----------------------------------------------------------------------------
elaborate ${HDL_NAME}
set_top_module ${HDL_NAME}
check_design -unresolved ${HDL_NAME}
get_db current_design
check_library

#-----------------------------------------------------------------------------
# Constraints
#-----------------------------------------------------------------------------
# read_sdc ${BACKEND_DIR}/synthesis/constraints/${HDL_NAME}.sdc
# report timing -lint
report_timing -unconstrained
gui_show

#-----------------------------------------------------------------------------
# Pos "Elaborate" Attributes (manually set)
#-----------------------------------------------------------------------------
set_db auto_ungroup none ;# (none|both) ungrouping will not be performed

#-----------------------------------------------------------------------------
# Generic optimization (technology independent)
#-----------------------------------------------------------------------------
syn_generic ${HDL_NAME} 

#-----------------------------------------------------------------------------
# Agressively optimization (area, timing, power) and mapping
#-----------------------------------------------------------------------------
syn_map ${HDL_NAME} 
get_db insts .base_cell.name -u ;# List all cell names used in the current design.

#-----------------------------------------------------------------------------
# Preparing and generating output data (reports, verilog netlist)
#-----------------------------------------------------------------------------
report_design_rules > ${RPT_DIR}/${HDL_NAME}_drc.rpt
report_area > ${RPT_DIR}/${HDL_NAME}_area.rpt ;# report_area -detail 
report_timing > ${RPT_DIR}/${HDL_NAME}_timing.rpt
report_gates > ${RPT_DIR}/${HDL_NAME}_gates.rpt
report_qor > ${RPT_DIR}/${HDL_NAME}_qor.rpt
source ../scripts/common/sdf_width_wa.etf
write_sdf -edge check_edge -nonegchecks -setuphold split -recrem split -version 3.0 -design ${HDL_NAME}  > ${DEV_DIR}/${HDL_NAME}_worst_SPLIT.sdf
write_hdl ${HDL_NAME} > ${DEV_DIR}/${HDL_NAME}.v

set total [llength [get_db insts]]
set lvt [llength [get_db insts -if {.base_cell.name =~ *LVT*}]]
set hvt [llength [get_db insts -if {.base_cell.name =~ *HVT*}]]
set svt [expr {$total-$hvt-$lvt}]

puts "LVT: $lvt de $total ([expr {100.0 * $lvt / $total}]%)"
puts "HVT: $hvt de $total ([expr {100.0 * $hvt / $total}]%)"
puts "SVT: $svt de $total ([expr {100.0 * $svt / $total}]%)"

set_db power_engine joules ;# <joules or legacy>
report_sdb_annotation > ${RPT_DIR}/${HDL_NAME}_annotation.rpt;# -show_details unasserted -inputs
report_power -unit uW > ${RPT_DIR}/${HDL_NAME}_power.rpt

puts "LP a_i[7]   = [get_db {hnet:a_i[7]} .lp_computed_probability]"
puts "LP sum_o[7] = [get_db {hnet:sum_o[7]} .lp_computed_probability]"

# read_stimulus -allow_n_nets ${PROJECT_DIR}/frontend/${DESIGNS}_PRE-layout_5kns_10MHz.vcd
# read_stimulus -allow_n_nets ${PROJECT_DIR}/frontend/${DESIGNS}_PRE-layout_10kns_10MHz.vcd

exit
