set netlist [lindex $argv 0]

# Variaveis para armazenar a quantidade de entradas e saidas
set q_inputs 0
set q_outputs 0

set entradas {}
set saidas {}

# Leitura do arquivo netlist
set fp [open $netlist r]
set conteudo_netlist [read $fp]
close $fp

# Lendo linha a linha do arquivo
foreach linha [split $conteudo_netlist "\n"] {
	if {[regexp {^\s*input\s+(.*?)\s*;} $linha -> lista_input]} {
		regsub -all {\[[^\]]*\]} $lista_input "" lista_input
		foreach input [split $lista_input ","] {
			incr q_inputs
			lappend entradas [string trim $input]
		}
	}
}

foreach linha [split $conteudo_netlist "\n"] {
	if {[regexp {^\s*output\s+(.*?)\s*;} $linha -> lista_output]} {
		regsub -all {\[[^\]]*\]} $lista_output "" lista_output
		foreach output [split $lista_output ","] {
			incr q_outputs
			lappend saidas [string trim $output]
		}
	}
}

puts "Quantidade de entrada: $q_inputs"
puts "Entradas: [join $entradas {, }]"
puts "\nQuantidade de saída: $q_outputs"
puts "Saídas: [join $saidas {, }]"