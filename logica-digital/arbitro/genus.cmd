# Cadence Genus(TM) Synthesis Solution, Version 21.10-p002_1, built Aug 20 2021 10:13:13

# Date: Tue Nov 10 16:35:14 2026
# Host: lad-09 (x86_64 w/Linux 4.18.0-553.183.1.el8_10.x86_64) (14cores*20cpus*1physical cpu*13th Gen Intel(R) Core(TM) i5-13500 24576KB)
# OS:   Rocky Linux release 8.10 (Green Obsidian)

read-libs fast_vdd1v0_basicCells_hvt.lib
read-lib fast_vdd1v0_basicCells_hvt.lib
read_lib fast_vdd1v0_basicCells_hvt.lib
read_libs fast_vdd1v0_basicCells_hvt.lib
read_hdl -sv arbitro_comportamental.sv
elaborate
syn_gen
syn_map
report gates > arbitros_gates.txt
gui-show
gui_show
report_sequential > arbitro_sequencial.txt
write_netlist > arbitro_netlist.txt
write_sdf > atrasos_arbitro.sdf
write_netlist > arbitro_sintetizado.v
