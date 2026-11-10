# Clock de 100 MHz da Nexys A7-100T
set_property PACKAGE_PIN E3 [get_ports {clk}]
set_property IOSTANDARD LVCMOS33 [get_ports {clk}]
create_clock -name clk_100MHz -period 10.000 [get_ports {clk}]
# Primeiro LED de usuario: LD0
set_property PACKAGE_PIN H17 [get_ports {led}]
set_property IOSTANDARD LVCMOS33 [get_ports {led}]