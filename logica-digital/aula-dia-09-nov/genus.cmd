# Cadence Genus(TM) Synthesis Solution, Version 21.10-p002_1, built Aug 20 2021 10:13:13

# Date: Mon Nov 09 16:50:13 2026
# Host: lad-09 (x86_64 w/Linux 4.18.0-553.183.1.el8_10.x86_64) (14cores*20cpus*1physical cpu*13th Gen Intel(R) Core(TM) i5-13500 24576KB)
# OS:   Rocky Linux release 8.10 (Green Obsidian)

read_libs fast_vdd1v0_basicCells_hvt.lib
read_hdl -sv somador.sv
elaborate
report gates
syn_generic
syn_map
gui_show
report gates
report_timing -unconstrained
report_gates
report_sequential
write_netlist > netlist.txt
