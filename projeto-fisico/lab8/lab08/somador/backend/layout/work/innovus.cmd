#######################################################
#                                                     
#  Innovus Command Logging File                     
#  Created on Tue Dec  8 16:44:48 2026                
#                                                     
#######################################################

#@(#)CDS: Innovus v21.15-s110_1 (64bit) 09/23/2022 13:08 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: NanoRoute 21.15-s110_1 NR220912-2004/21_15-UB (database version 18.20.592) {superthreading v2.17}
#@(#)CDS: AAE 21.15-s039 (64bit) 09/23/2022 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: CTE 21.15-s038_1 () Sep 20 2022 11:42:13 ( )
#@(#)CDS: SYNTECH 21.15-s012_1 () Sep  5 2022 10:25:51 ( )
#@(#)CDS: CPE v21.15-s076
#@(#)CDS: IQuantus/TQuantus 21.1.1-s867 (64bit) Sun Jun 26 22:12:54 PDT 2022 (Linux 3.10.0-693.el7.x86_64)

#@ source /home/aluno/njr/CI-inovador/projeto-fisico/lab8/lab08/somador/backend/layout/scripts/layout.tcl
#@ Begin verbose source (pre): source /home/aluno/njr/CI-inovador/projeto-fisico/lab8/lab08/somador/backend/layout/scripts/layout.tcl
#@ source ../../synthesis/scripts/common/variables.tcl
#@ Begin verbose source ../../synthesis/scripts/common/variables.tcl (pre)
set PROJECT_DIR $env(PROJECT_DIR)
set TECH_DIR $env(TECH_DIR)
set LEF_DIR $env(LEF_DIR)
set DESIGNS $env(DESIGNS)
set DESIGNS $env(DESIGNS)
set HDL_NAME $env(HDL_NAME)
set RTL_FILES $env(RTL_FILES)
set INTERCONNECT_MODE ple
set MAIN_CLOCK_NAME $env(MAIN_CLOCK_NAME)
set MAIN_RST_NAME $env(MAIN_RST_NAME)
set BEST_LIB_OPERATING_CONDITION $env(BEST_LIB_OPERATING_CONDITION)
set WORST_LIB_OPERATING_CONDITION $env(WORST_LIB_OPERATING_CONDITION)
set period_clk $env(period_clk)
set clk_uncertainty $env(clk_uncertainty)
set clk_latency $env(clk_latency)
set in_delay $env(in_delay)
set out_delay $env(out_delay)
set out_load $env(out_load)
set slew $env(slew)
set slew_min_rise $env(slew_min_rise)
set slew_min_fall $env(slew_min_fall)
set slew_max_rise $env(slew_max_rise)
set slew_max_fall $env(slew_max_fall)
set WORST_LIST $env(WORST_LIST)
set BEST_LIST $env(BEST_LIST)
set LEF_LIST $env(LEF_LIST)
set WORST_CAP_LIST $env(WORST_CAP_LIST)
set QRC_LIST $env(QRC_LIST)
set CAP_MAX $env(CAP_MAX)
set CAP_MIN $env(CAP_MIN)
set NET_ZERO $env(NET_ZERO)
set NET_ONE $env(NET_ONE)
set BUFFERS_CTS $env(BUFFERS_CTS)
set INVERTERS_CTS $env(INVERTERS_CTS)
set LEFT_CORE_PINS $env(LEFT_CORE_PINS)
set TOP_CORE_PINS $env(TOP_CORE_PINS)
set RIGHT_CORE_PINS $env(RIGHT_CORE_PINS)
set BOTTOM_CORE_PINS $env(BOTTOM_CORE_PINS)
#@ End verbose source ../../synthesis/scripts/common/variables.tcl
#@ source ${PROJECT_DIR}/backend/synthesis/scripts/common/path.tcl
#@ Begin verbose source /home/aluno/njr/CI-inovador/projeto-fisico/lab8/lab08/somador/backend/synthesis/scripts/common/path.tcl (pre)
set BACKEND_DIR ${PROJECT_DIR}/backend
set SYNT_DIR ${BACKEND_DIR}/synthesis
set SCRIPT_DIR ${SYNT_DIR}/scripts
set RPT_DIR ${SYNT_DIR}/reports
set DEV_DIR ${SYNT_DIR}/deliverables
set LAYOUT_DIR ${BACKEND_DIR}/layout
set FRONTEND_DIR ${PROJECT_DIR}/frontend
set OTHERS ""
lappend FRONTEND_DIR $OTHERS
lappend LIB_DIR ${TECH_DIR}/io
lappend LEF_DIR ${TECH_DIR}/giolib045_v3.3/lef
#@ End verbose source /home/aluno/njr/CI-inovador/projeto-fisico/lab8/lab08/somador/backend/synthesis/scripts/common/path.tcl
set_db init_power_nets $NET_ONE
set_db init_ground_nets $NET_ZERO
read_mmmc ${LAYOUT_DIR}/scripts/${DESIGNS}.view
#@ Begin verbose source /home/aluno/njr/CI-inovador/projeto-fisico/lab8/lab08/somador/backend/layout/scripts/somador.view (pre)
create_library_set -name fast -timing $BEST_LIST
create_library_set -name slow -timing $WORST_LIST
create_rc_corner -name rc_best -cap_table $CAP_MIN -temperature 0
create_rc_corner -name rc_worst -cap_table $CAP_MAX -temperature 125
create_opcond -name oc_slow -process {1.0} -voltage {0.90} -temperature {125} 
create_opcond -name oc_fast -process {1.0} -voltage {1.32} -temperature {0} 
create_timing_condition -name slow_timing -library_sets [list slow] -opcond oc_slow
create_timing_condition -name fast_timing -library_sets [list fast] -opcond oc_fast
create_delay_corner -name slow_max -timing_condition slow_timing -rc_corner rc_worst
create_delay_corner -name fast_min -timing_condition fast_timing -rc_corner rc_best
create_constraint_mode -name normal_genus_slow_max -sdc_files ${PROJECT_DIR}/backend/synthesis/constraints/$DESIGNS.sdc
create_analysis_view -name analysis_normal_slow_max -constraint_mode {normal_genus_slow_max} -delay_corner slow_max
create_analysis_view -name analysis_normal_fast_min -constraint_mode {normal_genus_slow_max} -delay_corner fast_min
set_analysis_view -setup [list analysis_normal_slow_max] -hold [list analysis_normal_fast_min]
#@ End verbose source /home/aluno/njr/CI-inovador/projeto-fisico/lab8/lab08/somador/backend/layout/scripts/somador.view
read_physical -lef $LEF_LIST
read_netlist ../../synthesis/deliverables/${DESIGNS}.v
init_design
set NODEPROCESS 45 ;
set METAL_LAYERS "Metal1 Metal2 Metal3 Metal4 Metal5 Metal6 Metal7 Metal8 Metal9 Metal10 Metal11"
set RING_DISTRIBUTION "bottom Metal11 top Metal11 right Metal10 left Metal10" ;
set RING_BOTTOM_TOP "Metal11" ;
set RING_LEFT_RIGHT "Metal10" ;
set STRIPE_LAYER "Metal6" ;
set TOP_ROUTING_LAYER 11 ;
set METAL1 Metal1 ;
set METAL2 Metal2 ;
set METAL3 Metal3 ;
set METAL4 Metal4 ;
set METAL5 Metal5 ;
set METAL6 Metal6 ;
set METAL7 Metal7 ;
set METAL8 Metal8 ;
set METAL9 Metal9 ;
set METAL10 Metal10 ;
set METAL11 Metal11 ;
set METALTOP Metal11 ;
set_db design_power_effort high ;
set_db design_flow_effort extreme ;
set_db design_process_node $NODEPROCESS ;
set_db extract_rc_effort_level high ;
get_db design_top_routing_layer
set_db design_top_routing_layer $TOP_ROUTING_LAYER ;
delete_global_net_connections
connect_global_net $NET_ONE -type pg_pin -pin_base_name $NET_ONE -inst_base_name *
connect_global_net $NET_ZERO -type pg_pin -pin_base_name $NET_ZERO -inst_base_name *
connect_global_net $NET_ONE -type tie_hi
connect_global_net $NET_ZERO -type tie_lo
connect_global_net $NET_ONE -type tie_hi -pin $NET_ONE -inst *
connect_global_net $NET_ZERO -type tie_lo  -pin $NET_ZERO -inst *
create_floorplan -site CoreSite -core_density_size 1 .75 3.0 3.0 3.0 3.0
edit_pin -fixed_pin 1 -unit micron -spread_direction clockwise -side Left -layer 1 -spread_type center -spacing 1.0 -pin $LEFT_CORE_PINS
edit_pin -fixed_pin 1 -unit micron -spread_direction clockwise -edge 1 -layer 1 -spread_type center -spacing 1.0 -pin $TOP_CORE_PINS
edit_pin -fixed_pin 1 -unit micron -spread_direction clockwise -edge 2 -layer 1 -spread_type center -spacing 1.0 -pin $RIGHT_CORE_PINS
edit_pin -fixed_pin 1 -unit micron -spread_direction clockwise -edge 3 -layer 1 -spread_type center -spacing 1.0 -pin $BOTTOM_CORE_PINS
set_db add_rings_skip_shared_inner_ring none
set_db add_rings_avoid_short 1
set_db add_rings_ignore_rows 0
set_db add_rings_extend_over_row 0
add_rings -type core_rings -jog_distance 2.5 -threshold 1 -nets "$NET_ONE $NET_ZERO" -follow core -layer $RING_DISTRIBUTION -width 1.0 -spacing 1.25 -offset 0.5
add_stripes -nets "$NET_ONE $NET_ZERO" -layer $STRIPE_LAYER -direction vertical -width 0.28 -spacing 0.8 -set_to_set_distance 5 -start_from left -switch_layer_over_obs false -max_same_layer_jog_length 2 -pad_core_ring_top_layer_limit $METALTOP -pad_core_ring_bottom_layer_limit $METAL1 -block_ring_top_layer_limit $METAL1 -block_ring_bottom_layer_limit $METAL1 -use_wire_group 0 -snap_wire_center_to_grid none -start_offset 1 ;
route_special -connect core_pin -layer_change_range "${METAL1}(1) ${METALTOP}($TOP_ROUTING_LAYER)" -block_pin_target nearest_target -core_pin_target first_after_row_end -allow_jogging 1 -crossover_via_layer_range "${METAL1}(1) ${METALTOP}($TOP_ROUTING_LAYER)" -nets "$NET_ONE $NET_ZERO" -allow_layer_change 1 -target_via_layer_range "${METAL1}(1) ${METALTOP}($TOP_ROUTING_LAYER)" -stripe_layer_range "1 $TOP_ROUTING_LAYER"
#@ End verbose source: /home/aluno/njr/CI-inovador/projeto-fisico/lab8/lab08/somador/backend/layout/scripts/layout.tcl
gui_show
gui_select -point {0.03750 0.03300}
gui_pan -13.78950 -2.39700
gui_select -rect {15.38700 17.48200 15.82650 17.98450}
gui_select -rect {14.69600 17.35600 17.71100 15.72300}
eval_legacy {::Win::updateGLWin selectiononly}
gui_select -point {24.81000 18.14150}
gui_select -rect {13.43950 17.41900 17.52250 14.40350}
eval_legacy {::Win::updateGLWin selectiononly}
eval_legacy {::Win::updateGLWin selectiononly}
eval_legacy {::Win::updateGLWin selectiononly}
eval_legacy {::Win::updateGLWin selectiononly}
eval_legacy {::Win::updateGLWin selectiononly}
eval_legacy {::Win::updateGLWin selectiononly}
eval_legacy {::Win::updateGLWin selectiononly}
eval_legacy {::Win::updateGLWin selectiononly}
eval_legacy {::Win::updateGLWin selectiononly}
eval_legacy {::Win::updateGLWin selectiononly}
eval_legacy {::Win::updateGLWin selectiononly}
eval_legacy {::Win::updateGLWin selectiononly}
eval_legacy {::Win::updateGLWin selectiononly}
eval_legacy {::Win::updateGLWin selectiononly}
eval_legacy {::Win::updateGLWin selectiononly}
eval_legacy {::Win::updateGLWin selectiononly}
eval_legacy {::Win::updateGLWin selectiononly}
gui_select -point {17.02000 16.79100}
set_layer_preference violation -is_visible 0
set_layer_preference violation -is_visible 1
set_layer_preference violation -is_visible 0
set_layer_preference violation -is_visible 1
set_layer_preference violation -is_selectable 0
set_layer_preference violation -is_selectable 1
set_layer_preference allLayers -is_visible 0
set_layer_preference allLayers -is_selectable 0
set_layer_preference allLayers -is_visible 1
set_layer_preference allLayers -is_selectable 1
gui_pan -8.46950 -12.43600
gui_select -rect {16.57750 10.41000 17.97250 8.59250}
gui_select -point {16.90150 8.29750}
gui_pan -0.26400 -7.29150
gui_select -point {16.93900 9.87950}
set_layer_preference violation -is_visible 1
gui_select -point {16.96450 16.45650}
gui_select -point {16.88900 16.67900}
gui_select -point {17.36550 16.33700}
gui_select -rect {17.08300 16.71350 20.06750 13.78300}
gui_select -point {19.70450 13.99800}
gui_select -rect {19.63750 13.91750 18.52150 14.06500}
gui_select -point {19.79900 13.95750}
set_layer_preference M1Wire -is_visible 1
set_layer_preference M1Track -is_visible 1
set_layer_preference M1Pin -is_visible 1
set_layer_preference M1RB -is_visible 1
set_layer_preference M1Vio -is_visible 1
set_layer_preference M1Patch -is_visible 1
set_layer_preference M1EOL -is_visible 1
set_layer_preference M1LineEnd -is_visible 1
set_db edit_wire_type regular
set_db edit_wire_layer_vertical Metal1
set_db edit_wire_layer_vertical Metal2
set_db edit_wire_layer_vertical Metal3
set_db edit_wire_layer_vertical Metal2
set_db edit_wire_layer_horizontal Metal3
set_db edit_wire_layer_horizontal Metal1
gui_pan 0.15350 8.06900
gui_select -rect {13.63800 17.45950 17.40350 14.26350}
eval_legacy {::Win::updateGLWin selectiononly}
eval_legacy {::Win::updateGLWin selectiononly}
eval_legacy {::Win::updateGLWin selectiononly}
eval_legacy {::Win::updateGLWin selectiononly}
eval_legacy {::Win::updateGLWin selectiononly}
eval_legacy {::Win::updateGLWin selectiononly}
eval_legacy {::Win::updateGLWin selectiononly}
gui_pan -1.13800 5.20100
gui_pan 4.57100 13.39250
gui_pan 0.71800 13.85700
gui_pan 9.01250 14.43500
exit
