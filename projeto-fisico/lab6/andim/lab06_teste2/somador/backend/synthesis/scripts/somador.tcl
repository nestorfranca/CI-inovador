get_db design_power_effort
set_db design_power_effort high
get_db opt_leakage_to_dynamic_ratio 
set_db opt_leakage_to_dynamic_ratio 1

# Last update: 2026/03/08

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
#read_sdc ${BACKEND_DIR}/synthesis/constraints/${HDL_NAME}.sdc
#report_timing -lint
report_timing -unconstrain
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

# Power 10 MHz
#read_stimulus -allow_n_nets ${PROJECT_DIR}/frontend/${DESIGNS}_PRE-layout_5kns_10MHz.vcd
#read_stimulus -allow_n_nets ${PROJECT_DIR}/frontend/${DESIGNS}_PRE-layout_10kns_10MHz.vcd
# Power 100 MHz
#read_stimulus -allow_n_nets ${PROJECT_DIR}/frontend/${DESIGNS}_PRE-layout_0p5kns_100MHz.vcd
#read_stimulus -allow_n_nets ${PROJECT_DIR}/frontend/${DESIGNS}_PRE-layout_1kns_100MHz.vcd
# Power 500 MHz
#read_stimulus -allow_n_nets ${PROJECT_DIR}/frontend/${DESIGNS}_PRE-layout_0p1kns_500MHz.vcd
#read_stimulus -allow_n_nets ${PROJECT_DIR}/frontend/${DESIGNS}_PRE-layout_0p2kns_500MHz.vcd
# Power 1000 MHz
#read_stimulus -allow_n_nets ${PROJECT_DIR}/frontend/${DESIGNS}_PRE-layout_0p05kns_1000MHz.vcd
#read_stimulus -allow_n_nets ${PROJECT_DIR}/frontend/${DESIGNS}_PRE-layout_0p1kns_1000MHz.vcd
#report_power -unit uW
