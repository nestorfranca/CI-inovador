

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
set_db [get_db library_domain *best] .default true 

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
read_sdc ${BACKEND_DIR}/synthesis/constraints/${HDL_NAME}.sdc
# report_timing -unconstrained
report_timing -lint
# gui_show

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
# report_design_rules > ${REPORTS_DIR}/${HDL_NAME}_drc_BEST.rpt
# report_area > ${REPORTS_DIR}/${HDL_NAME}_area_BEST.rpt ;# report_area -detail 
# report_timing > ${REPORTS_DIR}/${HDL_NAME}_timing_BEST.rpt
# report_gates > ${REPORTS_DIR}/${HDL_NAME}_gates_BEST.rpt
# report_qor > ${REPORTS_DIR}/${HDL_NAME}_qor_BEST.rpt
# report_timing -from a_i[0] -to sum_temp_reg[7]/D > ${REPORTS_DIR}/${HDL_NAME}_timing_a_i_BEST.rpt
# source ../scripts/common/sdf_width_wa.etf
# write_sdf -edge check_edge -nonegchecks -setuphold split -recrem split -version 3.0 -design ${HDL_NAME}  > ${DELIVERABLES_DIR}/${HDL_NAME}_BEST_SPLIT.sdf
# write_hdl ${HDL_NAME} > ${DELIVERABLES_DIR}/${HDL_NAME}_BEST.v





