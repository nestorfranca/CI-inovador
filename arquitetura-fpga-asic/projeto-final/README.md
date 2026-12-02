# ULA de 8 bits: síntese ASIC (Genus) e simulação (Xcelium)

Trabalho Final de Arquitetura de FPGAs e ASICs (CI Inovador 2).
ULA de 8 bits em SystemVerilog, sintetizada no Cadence Genus em duas tecnologias (45 nm e 180 nm) e simulada em nível de RTL e de portas no Cadence Xcelium.

## 1. Estrutura de pastas

```
projeto-final/
├── cfg/
│   ├── variables.tcl        # lê as variáveis exportadas pelo run_first.sh
│   └── path.tcl             # monta caminhos de entrada e saída por tecnologia
├── library/
│   ├── 045/                 # gscl45nm.lib  (Genus)  e  gscl45nm.v  (Xcelium)
│   └── 180/                 # gscl180nm.lib (Genus)  e  gscl180nm.v (Xcelium)
├── outputs/                 # gerada: netlists e SDC, uma subpasta por tecnologia
├── reports/                 # gerada: relatórios do Genus, uma subpasta por tecnologia
├── run_rtl/
│   └── run_rtl.sh           # simulação RTL
├── run_synt/
│   └── run_post_synth.sh    # simulação em nível de portas (recebe 045 ou 180)
├── source/
│   └── ula.sv               # RTL da ULA
├── tb/
│   └── ula_tb.sv            # testbench auto-verificável
├── work/                    # gerada: diretório de execução do Genus (logs)
├── run_first.sh             # fluxo completo: RTL, síntese e pós-síntese
└── ula.tcl                  # script TCL de síntese do Genus
```

Arquivos principais:

| Arquivo | Função |
|---|---|
| `source/ula.sv` | Módulo `ula` (entradas `A`, `B`, `M`, `S[2:0]`; saída `F`) |
| `tb/ula_tb.sv` | Aplica 29 testes, compara com o esperado e imprime o relatório |
| `ula.tcl` | Lê biblioteca e RTL, sintetiza, gera relatórios e a netlist |
| `cfg/*.tcl` | Variáveis e caminhos, comuns às duas tecnologias |
| `run_first.sh` | Executa, na ordem: simulação RTL, e para cada tecnologia, Genus e simulação pós-síntese |

## 2. Pré-requisitos

- Linux com **bash 4 ou superior** (o script usa arrays associativos).
- **Cadence Xcelium** (`xrun`): testado com `xrun 24.09-s001`.
- **Cadence Genus** (`genus`): versão `genus 21.10-p002_1`.
- Bibliotecas tecnológicas, em `library/<tecnologia>/`:

| Tecnologia | Liberty (Genus) | Modelo Verilog das células (Xcelium) |
|---|---|---|
| 45 nm | `library/045/gscl45nm.lib` | `library/045/gscl45nm.v` |
| 180 nm | `library/180/gscl180nm.lib` | `library/180/gscl180nm.v` |

A tecnologia é escolhida pela pasta (`045` ou `180`). Se os arquivos tiverem outros nomes, ajuste os dicionários `liberty` e `verilog` no começo do `run_first.sh`.

Antes de executar, `genus` e `xrun` precisam estar no `PATH`. Verifique com:

```bash
which genus xrun
```

Variável a ajustar: nenhuma além das bibliotecas. `PROJECT_DIR` é a pasta atual, então **todos os comandos abaixo devem ser executados na raiz do projeto** (`cd projeto-final`).

Execute sempre com `bash`, e não com `source`.

## 3. Operações da ULA

`A` e `B` são tratados como números sem sinal. `F` tem sempre 8 bits; quando o resultado excede 8 bits, usam-se os 8 bits menos significativos.

| M | S[2:0] | Operação | M | S[2:0] | Operação |
|---|---|---|---|---|---|
| 0 | 000 | `A + B` | 1 | 000 | `~A` |
| 0 | 001 | `A - B` | 1 | 001 | `~(A \| B)` |
| 0 | 010 | `A * B` | 1 | 010 | `~(A & B)` |
| 0 | 011 | `A / B` | 1 | 011 | `~(A ^ B)` |
| 0 | 100 | `A - 1` | 1 | 100 | `A & B` |
| 0 | 101 | `B - 1` | 1 | 101 | `A \| B` |
| 0 | 110 | `A + ~B` | 1 | 110 | `A ^ B` |
| 0 | 111 | `~A + B` | 1 | 111 | `~B` |

**Divisão:** quociente inteiro.
**Divisão por zero:** quando `B = 0`, a saída é `F = 8'h00` (decisão de projeto). Está coberta no teste `CT20.3`.

## 4. Simulação RTL

Comando:

```bash
bash run_rtl/run_rtl.sh
```

O script entra em `run_rtl/` e executa o `xrun` com `tb/ula_tb.sv` e `source/ula.sv`. O log fica em `run_rtl/xrun.log`.

Para ver o resultado:

```bash
grep -E "Total de testes|Testes aprovados|Testes reprovados|VERIFICACAO" run_rtl/xrun.log
```

Resultado esperado: `Total de testes : 29`, `Testes reprovados: 0` e `VERIFICACAO APROVADA`.

## 5. Síntese lógica (Genus)

Uma tecnologia por vez:

```bash
bash run_first.sh 045      # 45 nm
bash run_first.sh 180      # 180 nm
```

Sem argumento, o `run_first.sh` executa as duas tecnologias em sequência:

```bash
bash run_first.sh
```

O fluxo executa a simulação RTL, depois o Genus (`ula.tcl`) e, em seguida, a simulação em nível de portas da tecnologia escolhida. Se qualquer etapa falhar, o script para.

O Genus roda em `work/<tecnologia>/` e gera:

| Arquivo | Local |
|---|---|
| Netlist Verilog | `outputs/<tecnologia>/ula.v` |
| Restrições (SDC) | `outputs/<tecnologia>/ula.sdc` |
| Relatório de área | `reports/<tecnologia>/ula_area.rpt` |
| Relatório de potência | `reports/<tecnologia>/ula_power.rpt` |
| Relatório de portas (gates) | `reports/<tecnologia>/ula_gates.rpt` |
| Relatório de QoR | `reports/<tecnologia>/ula_qor.rpt` |
| Relatório de timing | `reports/<tecnologia>/ula_timing.rpt` |
| Log do Genus | `work/<tecnologia>/genus.log` |

Para consultar área e potência:

```bash
cat reports/045/ula_area.rpt
cat reports/045/ula_power.rpt
cat reports/180/ula_area.rpt
cat reports/180/ula_power.rpt
```

## 6. Simulação em nível de portas

A simulação pós-síntese usa o testbench, a netlist gerada pelo Genus e o modelo Verilog das células da tecnologia. Ela precisa da netlist, então a síntese deve ter sido executada antes.

```bash
bash run_synt/run_post_synth.sh 045
bash run_synt/run_post_synth.sh 180
```

O `xrun` roda em `run_synt/<tecnologia>/`, e o log fica em `run_synt/<tecnologia>/xrun.log`.

## 7. Como identificar os resultados

**Teste aprovado.** Cada teste imprime `[PASSOU]` e o nome. O relatório final termina com:

```
Total de testes : 29
Testes aprovados: 29
Testes reprovados: 0
VERIFICACAO APROVADA
```

**Teste reprovado.** O teste imprime `[FALHOU]`, os operandos, o resultado obtido e o esperado. Ao final aparece `VERIFICACAO REPROVADA`, e a simulação termina com `$fatal` (o `xrun` sai com código diferente de zero e o `run_first.sh` para).


## 8. Particularidades do fluxo

- **Execução com `bash`.** Não use `source run_first.sh`: com falha, o shell atual é encerrado.
- **ULA combinacional.** Não há clock nem reset. Não é usado SDC de entrada; o relatório de timing é gerado com `-unconstrained` e mostra os atrasos dos caminhos, sem *slack*.
- **Potência.** Sem arquivo de atividade de chaveamento, o `report_power` usa valores padrão. Os números são estimativas e servem para comparar as tecnologias.
- **Simulação pós-síntese sem SDF.** A netlist é simulada sem atrasos de células (atraso zero). O testbench aguarda 10 ns por teste, então a verificação é puramente funcional.
- **Modelo das células.** O Genus lê o `.lib` (área, atraso e potência); o Xcelium lê o `.v` (comportamento). São arquivos diferentes e cada tecnologia tem os seus.
- **Saída colorida.** O testbench usa códigos ANSI. Em editores de texto, o `xrun.log` mostra os códigos crus (`\033[32m`); no terminal aparecem como cores.
- **Reexecução.** Rodar de novo a mesma tecnologia sobrescreve netlist, relatórios e logs dela; a outra tecnologia não é afetada. O arquivo `xrun.history` é acumulativo.
- **Arquivos gerados.** `outputs/`, `reports/`, `work/`, `xcelium.d/`, `xrun.log` e `ula.vcd` são produzidos pela execução e não fazem parte do código-fonte.