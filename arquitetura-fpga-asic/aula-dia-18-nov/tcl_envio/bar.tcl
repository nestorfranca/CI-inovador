# Uso: tclsh gates.tcl netlist.v
set netlist [lindex $argv 0]

# Declaracoes encontradas e listas de pinos
set q_inputs 0
set q_outputs 0
set entradas {}
set saidas {}

# Leitura do arquivo netlist
set fp [open $netlist r]
set conteudo_netlist [read $fp]
close $fp

# Remove comentarios de linha (//)
set conteudo_netlist [regsub -all {//[^\n]*} $conteudo_netlist ""]

# Le linha a linha, acumulando ate achar ";" (declaracoes multilinha)
set buffer ""
foreach linha [split $conteudo_netlist "\n"] {

    # Ignora diretivas como `timescale (nao terminam com ;)
    if {[string match "`*" [string trim $linha]]} {
        continue
    }

    append buffer " " [string trim $linha]

    # Declaracao ainda incompleta: vai para a proxima linha
    if {[string first ";" $buffer] < 0} {
        continue
    }

    # Aqui o buffer tem uma declaracao completa
    if {[regexp {^\s*(input|output)\s+(.*?)\s*;} $buffer -> tipo lista]} {

        # Barramento [msb:lsb]? Vale para todos os nomes da declaracao
        set barramento 0
        if {[regexp {\[(\d+)\s*:\s*(\d+)\]} $lista -> msb lsb]} {
            set barramento 1
            regsub {\[[^\]]*\]} $lista "" lista   ;# tira o [msb:lsb] do texto
        }

        foreach nome [split $lista ","] {
            set nome [string trim $nome]
            if {$nome eq ""} {
                continue
            }

            # Monta os pinos: nome simples ou todas as variacoes do barramento
            set pinos {}
            if {$barramento} {
                set passo [expr {$msb >= $lsb ? -1 : 1}]
                set i $msb
                while {1} {
                    lappend pinos "${nome}\[$i\]"
                    if {$i == $lsb} {
                        break
                    }
                    incr i $passo
                }
            } else {
                lappend pinos $nome
            }

            if {$tipo eq "input"} {
                incr q_inputs
                lappend entradas {*}$pinos
            } else {
                incr q_outputs
                lappend saidas {*}$pinos
            }
        }
    }

    set buffer ""
}

puts "Inputs declarados: $q_inputs"
puts "Total de pinos de entrada: [llength $entradas]"
puts "Entradas: [join $entradas {, }]"
puts ""
puts "Outputs declarados: $q_outputs"
puts "Total de pinos de saida: [llength $saidas]"
puts "Saidas: [join $saidas {, }]"