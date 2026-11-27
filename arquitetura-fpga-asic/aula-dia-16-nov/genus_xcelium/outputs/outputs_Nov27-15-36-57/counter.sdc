# ####################################################################

#  Created by Genus(TM) Synthesis Solution 21.10-p002_1 on Fri Nov 27 15:36:59 -03 2026

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design counter

create_clock -name "clk" -period 10.0 -waveform {0.0 5.0} [get_ports clk]
set_clock_gating_check -setup 0.0 
set_input_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports m]
set_output_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {count[15]}]
set_output_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {count[14]}]
set_output_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {count[13]}]
set_output_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {count[12]}]
set_output_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {count[11]}]
set_output_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {count[10]}]
set_output_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {count[9]}]
set_output_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {count[8]}]
set_output_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {count[7]}]
set_output_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {count[6]}]
set_output_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {count[5]}]
set_output_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {count[4]}]
set_output_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {count[3]}]
set_output_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {count[2]}]
set_output_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {count[1]}]
set_output_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {count[0]}]
set_wire_load_mode "enclosed"
