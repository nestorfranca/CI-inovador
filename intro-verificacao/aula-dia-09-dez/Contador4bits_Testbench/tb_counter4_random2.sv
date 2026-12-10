`timescale 1ns/1ps

`include "./reference_model_counter4.sv";
`include "./counter4.sv";

// Classe de estimulos aleatorios
class Estimulo;

    rand bit rstn;

    constraint restricoes {
        rstn dist {0 := 10, 1 := 90};
    }

endclass


module tb_counter_random;

    // Sinais
    logic clk = 0;
    logic rstn;

    logic [3:0] out;
    logic [3:0] out_esperado;
    logic [3:0] out_anterior;

    // Quantidade de estimulos
    localparam NUM_TESTES = 1000;

    // Contadores
    int acertos = 0;
    int erros = 0;
    int resets = 0;
    int contagens = 0;
    int retornos_zero = 0;

    // Objeto da classe Estimulo
    Estimulo est;

    // Instanciacao do DUT
    counter dut (
        .clk(clk),
        .rstn(rstn),
        .out(out)
    );

    // Instanciacao do modelo de referencia
    reference_model ref_model (
        .clk(clk),
        .rstn(rstn),
        .out_esperado(out_esperado)
    );

    // Geracao do clock
    always #5 clk = ~clk;


    initial begin

        // Geracao das formas de onda
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_counter_random);

        $timeformat(-9, 0, " ns", 8);

        // Criacao do objeto
        est = new();

        // Reset inicial
        rstn = 0;

        @(posedge clk);
        #1;

        // Verificacao da inicializacao
        if (out !== 4'd0)
            $fatal(1, "Erro no reset inicial");


        // Geracao dos 1000 estimulos
        for (int i = 1; i <= NUM_TESTES; i++) begin

            @(negedge clk);

            // Randomizacao
            if (!est.randomize())
                $fatal(1, "Falha na randomizacao");

            // Aplicacao do estimulo
            rstn = est.rstn;

            // Armazenamento da saida anterior
            out_anterior = out;

            // Contabilizacao dos estimulos
            if (!rstn)
                resets++;
            else
                contagens++;

            // Aguarda a atualizacao do DUT
            // e do modelo de referencia
            @(posedge clk);
            #1;

            // Comparacao automatica
            if (out === out_esperado) begin

                acertos++;

                $display(
                    "PASS - CT%04d Tempo=%0t rstn=%b out=%d esperado=%d",
                    i, $time, rstn, out, out_esperado
                );

            end
            else begin

                erros++;

                $display(
                    "FAIL - CT%04d Tempo=%0t rstn=%b out=%d esperado=%d",
                    i, $time, rstn, out, out_esperado
                );

            end

            // Contabilizacao das transicoes 15 -> 0
            if (rstn &&
                out_anterior === 4'd15 &&
                out === 4'd0)

                retornos_zero++;

        end


        // Relatorio consolidado
        $display("==================================");
        $display("RELATORIO FINAL - RANDOM TESTBENCH");
        $display("==================================");

        $display("Total de testes: %0d", NUM_TESTES);
        $display("Total de acertos: %0d", acertos);
        $display("Total de erros: %0d", erros);

        $display("Ocorrencias de reset: %0d", resets);
        $display("Ocorrencias de contagem: %0d", contagens);
        $display("Transicoes 15 -> 0: %0d", retornos_zero);

        $display("Percentual de reset: %.2f%%",
                 100.0 * resets / NUM_TESTES);

        $display("Percentual de contagem: %.2f%%",
                 100.0 * contagens / NUM_TESTES);

        $display("Percentual de acertos: %.2f%%",
                 100.0 * acertos / NUM_TESTES);

        if (erros == 0)
            $display("VERIFICACAO APROVADA");
        else
            $display("VERIFICACAO REPROVADA");

        $display("==================================");

        $finish;

    end

endmodule