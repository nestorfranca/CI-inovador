# Uso: tclsh gates.tcl netlist.v
if {$argc < 1} {
    puts "Uso: tclsh gates.tcl <arquivo_netlist>"
    exit 1
}
set netlist [lindex $argv 0]

# Contadores e listas
set q_inputs   0   ;# quantidade de nomes declarados como input
set q_outputs  0
set q_bits_in  0   ;# quantidade de pinos reais (barramento conta por bit)
set q_bits_out 0
set entradas {}
set saidas   {}

# Leitura do arquivo
set fp [open $netlist r]
set conteudo_netlist [read $fp]
close $fp

# Remove comentarios de linha
set conteudo_netlist [regsub -all {//[^\n]*} $conteudo_netlist ""]

# Junta declaracoes multilinha: acumula ate achar ";"
set buffer ""
foreach linha [split $conteudo_netlist "\n"] {
    append buffer " " [string trim $linha]

    if {[string first ";" $buffer] < 0} {
        continue
    }

    # Declaracao completa em $buffer
    set tipo ""
    if {[regexp {^\s*(input|output)\s+(.*?)\s*;} $buffer -> tipo lista]} {

        # Largura do barramento (vale para todos os nomes da declaracao)
        set largura 1
        set msb 0
        set lsb 0
        if {[regexp {\[(\d+)\s*:\s*(\d+)\]} $lista -> msb lsb]} {
            set largura [expr {abs($msb - $lsb) + 1}]
            regsub {\[[^\]]*\]} $lista "" lista
        }

        foreach nome [split $lista ","] {
            set nome [string trim $nome]
            if {$nome eq ""} { continue }

            if {$tipo eq "input"} {
                incr q_inputs
                incr q_bits_in $largura
            } else {
                incr q_outputs
                incr q_bits_out $largura
            }

            # Monta a lista de pinos
            if {$largura == 1} {
                set pinos [list $nome]
            } else {
                set pinos {}
                set passo [expr {$msb >= $lsb ? -1 : 1}]
                for {set i $msb} {$i != $lsb + $passo * -1} {incr i $passo} {
                    lappend pinos "${nome}\[$i\]"
                }
            }

            if {$tipo eq "input"} {
                lappend entradas {*}$pinos
            } else {
                lappend saidas {*}$pinos
            }
        }
    }
    set buffer ""
}

# Resultados
puts "Inputs declarados : $q_inputs"
puts "Total de pinos de entrada: $q_bits_in"
puts "Lista de entradas: [join $entradas {, }]"
puts ""
puts "Outputs declarados: $q_outputs"
puts "Total de pinos de saida: $q_bits_out"
puts "Lista de saidas: [join $saidas {, }]"