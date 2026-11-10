## nexys_a7.xdc  --  ULA (módulo topo: ula)

## ===== Configuração da placa =====
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]

## ===== Clock de 100 MHz =====
set_property PACKAGE_PIN E3 [get_ports {clk}]
set_property IOSTANDARD LVCMOS33 [get_ports {clk}]
create_clock -name clk_100MHz -period 10.000 [get_ports {clk}]

## ===== A[7:0] -> chaves SW0..SW7 =====
set_property PACKAGE_PIN J15 [get_ports {A[0]}]
set_property PACKAGE_PIN L16 [get_ports {A[1]}]
set_property PACKAGE_PIN M13 [get_ports {A[2]}]
set_property PACKAGE_PIN R15 [get_ports {A[3]}]
set_property PACKAGE_PIN R17 [get_ports {A[4]}]
set_property PACKAGE_PIN T18 [get_ports {A[5]}]
set_property PACKAGE_PIN U18 [get_ports {A[6]}]
set_property PACKAGE_PIN R13 [get_ports {A[7]}]
set_property IOSTANDARD LVCMOS33 [get_ports {A[*]}]

## ===== B[7:0] -> chaves SW8..SW15 =====
## (SW8 e SW9 ficam num banco de 1.8 V)
set_property PACKAGE_PIN T8  [get_ports {B[0]}]
set_property PACKAGE_PIN U8  [get_ports {B[1]}]
set_property PACKAGE_PIN R16 [get_ports {B[2]}]
set_property PACKAGE_PIN T13 [get_ports {B[3]}]
set_property PACKAGE_PIN H6  [get_ports {B[4]}]
set_property PACKAGE_PIN U12 [get_ports {B[5]}]
set_property PACKAGE_PIN U11 [get_ports {B[6]}]
set_property PACKAGE_PIN V10 [get_ports {B[7]}]
set_property IOSTANDARD LVCMOS18 [get_ports {B[0] B[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {B[2] B[3] B[4] B[5] B[6] B[7]}]

## ===== Botões =====
## rst = BTNC, en = BTND
set_property PACKAGE_PIN N17 [get_ports {rst}]
set_property PACKAGE_PIN P18 [get_ports {en}]
## opcode[0] = BTNU, opcode[1] = BTNL, opcode[2] = BTNR
set_property PACKAGE_PIN M18 [get_ports {opcode[0]}]
set_property PACKAGE_PIN P17 [get_ports {opcode[1]}]
set_property PACKAGE_PIN M17 [get_ports {opcode[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {rst en opcode[*]}]

## ===== result[7:0] -> LEDs LD0..LD7 =====
set_property PACKAGE_PIN H17 [get_ports {result[0]}]
set_property PACKAGE_PIN K15 [get_ports {result[1]}]
set_property PACKAGE_PIN J13 [get_ports {result[2]}]
set_property PACKAGE_PIN N14 [get_ports {result[3]}]
set_property PACKAGE_PIN R18 [get_ports {result[4]}]
set_property PACKAGE_PIN V17 [get_ports {result[5]}]
set_property PACKAGE_PIN U17 [get_ports {result[6]}]
set_property PACKAGE_PIN U16 [get_ports {result[7]}]
set_property IOSTANDARD LVCMOS33 [get_ports {result[*]}]

## ===== carry -> LD8, zero -> LD9 =====
set_property PACKAGE_PIN V16 [get_ports {carry}]
set_property PACKAGE_PIN T15 [get_ports {zero}]
set_property IOSTANDARD LVCMOS33 [get_ports {carry zero}]

## ===== Entradas assíncronas (chaves e botões) =====
set_false_path -from [get_ports {A[*] B[*] rst en opcode[*]}]