# ==========================================
# NEANDER - NEXYS A7 100T
# FPGA: XC7A100T-CSG324
# Clock: 100 MHz
# ==========================================

# Clock de 100 MHz (periodo 10 ns, duty 50%)
set_property PACKAGE_PIN E3 [get_ports {clk}]
set_property IOSTANDARD LVCMOS33 [get_ports {clk}]
create_clock -name clk_100MHz -period 10.000 -waveform {0 5} [get_ports {clk}]

# Reset - CPU_RESETN (ativo em nivel baixo)
set_property PACKAGE_PIN C12 [get_ports {rst_n}]
set_property IOSTANDARD LVCMOS33 [get_ports {rst_n}]

# LED LD0 -> led (AC == 8'h08)
set_property PACKAGE_PIN H17 [get_ports {led}]
set_property IOSTANDARD LVCMOS33 [get_ports {led}]

# PC nos LEDs LD1..LD7 (7 bits)
set_property PACKAGE_PIN K15 [get_ports {pc_out[0]}]
set_property PACKAGE_PIN J13 [get_ports {pc_out[1]}]
set_property PACKAGE_PIN N14 [get_ports {pc_out[2]}]
set_property PACKAGE_PIN R18 [get_ports {pc_out[3]}]
set_property PACKAGE_PIN V17 [get_ports {pc_out[4]}]
set_property PACKAGE_PIN U17 [get_ports {pc_out[5]}]
set_property PACKAGE_PIN U16 [get_ports {pc_out[6]}]

# AC nos LEDs LD8..LD15 (8 bits)
set_property PACKAGE_PIN V16 [get_ports {ac_out[0]}]
set_property PACKAGE_PIN T15 [get_ports {ac_out[1]}]
set_property PACKAGE_PIN U14 [get_ports {ac_out[2]}]
set_property PACKAGE_PIN T16 [get_ports {ac_out[3]}]
set_property PACKAGE_PIN V15 [get_ports {ac_out[4]}]
set_property PACKAGE_PIN V14 [get_ports {ac_out[5]}]
set_property PACKAGE_PIN V12 [get_ports {ac_out[6]}]
set_property PACKAGE_PIN V11 [get_ports {ac_out[7]}]

set_property IOSTANDARD LVCMOS33 [get_ports {pc_out[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {ac_out[*]}]