
# XM-Sim Command File
# TOOL:	xmsim(64)	24.09-s001
#

set tcl_prompt1 {puts -nonewline "xcelium> "}
set tcl_prompt2 {puts -nonewline "> "}
set vlog_format %h
set vhdl_format %v
set real_precision 6
set display_unit auto
set time_unit module
set heap_garbage_size -200
set heap_garbage_time 0
set assert_report_level note
set assert_stop_level error
set autoscope yes
set assert_1164_warnings yes
set pack_assert_off {}
set severity_pack_assert_off {note warning}
set assert_output_stop_level failed
set tcl_debug_level 0
set relax_path_name 1
set vhdl_vcdmap XX01ZX01X
set intovf_severity_level ERROR
set probe_screen_format 0
set rangecnst_severity_level ERROR
set textio_severity_level ERROR
set vital_timing_checks_on 1
set vlog_code_show_force 0
set assert_count_attempts 1
set tcl_all64 false
set tcl_runerror_exit false
set assert_report_incompletes 0
set show_force 1
set force_reset_by_reinvoke 0
set tcl_relaxed_literal 0
set probe_exclude_patterns {}
set probe_packed_limit 4k
set probe_unpacked_limit 16k
set assert_internal_msg no
set svseed 1
set assert_reporting_mode 0
set vcd_compact_mode 0
set vhdl_forgen_loopindex_enum_pos 0
set xmreplay_dc_debug 0
set tcl_runcmd_interrupt next_command
set tcl_sigval_prefix {#}
alias . run
alias indago verisium
alias quit exit
database -open -vcd -into test.vcd _test.vcd1 -timescale fs
database -open -shm -into waves.shm waves -default
database -open -vcd -into verilog.dump _verilog.dump1 -timescale fs
probe -create -database waves tb.U1.reset tb.U1.clk tb.U1.w_a tb.U1.r_a tb.U1.d_a tb.U1.a_a tb.U1.pronto_a tb.U1.q_a tb.U1.w_b tb.U1.r_b tb.U1.d_b tb.U1.a_b tb.U1.pronto_b tb.U1.q_b
probe -create -database waves tb.d_b tb.a_a tb.a_b tb.clk tb.d_a tb.i tb.pronto_a tb.pronto_b tb.r_a tb.r_b tb.reset tb.w_a tb.w_b tb.x

simvision -input /home/aluno/njr/CI-inovador/logica-digital/aula-dia-08-dez/.simvision/2833930_aluno__autosave.tcl.svcf
