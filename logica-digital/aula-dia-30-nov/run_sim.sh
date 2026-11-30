
#gedit *.sv & 
echo  "================================================="

xrun -gui  -sdf_cmd_file sdf.cmd -timescale 1ns/10ps -linedebug -top tb -input restore.tcl -access +rw fast_*.v *.sv
