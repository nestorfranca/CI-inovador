
#gedit *.sv & 
echo  "================================================="
#sed -i 's/\[\([0-9]\+\)\]/_\1/g' teste_violacoes_mapped.v
#sed -i 's/\\//g' teste_violacoes_mapped.v
#sed -i 's/\\]//g' teste_violacoes_mapped.sdf
#sed -i 's/\\[/_/g' teste_violacoes_mapped.sdf
rm *.sdf.X
xrun -gui  -sdf_cmd_file sdf.cmd -timescale 1ns/10ps -linedebug -top tb -input restore.tcl -access +rw fast_*.v tb.sv *mapped.v
