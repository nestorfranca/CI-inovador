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