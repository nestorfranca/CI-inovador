set list_works "Arquitetura FPGA ASIC Inovador Circuito Integrado VLSI Microelectronics CMOS SystemVerilog"

#Escrita
set fp [open "works.txt" w]
puts $fp $list_works
close $fp

#Leitura
set fp [open "works.txt" r]
set works [read $fp]
close $fp

set sort_works [lsort $works]

puts $sort_works
