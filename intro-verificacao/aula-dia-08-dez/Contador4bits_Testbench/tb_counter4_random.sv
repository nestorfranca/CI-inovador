`timescale 1ns/1ps

// Classe de estímulos aleatórios
class Estimulo;

    rand bit rstn;

    constraint restricoes {
        rstn dist {0 := 10, 1 := 90};
    }

endclass


module tb_counter_random;

    // Declaração dos sinais
    logic clk = 0;
    logic rstn;
    logic [3:0] out;

    // Modelo de referência
    logic [3:0] out_esperado;
    logic [3:0] out_anterior;

    // Quantidade de estímulos aleatórios
    localparam NUM_TESTES = 1000;

    // Contadores
    int acertos = 0;
    int erros = 0;
    int resets = 0;
    int contagens = 0;
    int retornos_zero = 0;

    // Objeto da classe Estimulo
    Estimulo est;

    // Instanciação do DUT
    counter dut (
        .clk(clk),
        .rstn(rstn),
        .out(out)
    );

    // Geração do clock (período de 10 ns)
    always #5 clk = ~clk;

    initial begin

        // Geração das formas de onda
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_counter_random);

        // Configuração da unidade de tempo
        $timeformat(-9, 0, " ns", 8);

        // Criação do objeto
        est = new();

        // Inicialização por reset
        rstn = 0;
        out_esperado = 4'd0;

        @(posedge clk);
        #1;

        // Verificação do reset inicial
        if (out !== 4'd0)
            $fatal(1, "Falha no reset inicial");

        // Geração dos 1.000 estímulos aleatórios
        for (int i = 1; i <= NUM_TESTES; i++) begin

            // Aguarda a borda de descida
            @(negedge clk);

            // Gera e verifica a randomização
            if (!est.randomize())
                $fatal(1, "Falha na randomizacao");

            // Aplica o estímulo ao DUT
            rstn = est.rstn;

            // Armazena a saída anterior do DUT
            out_anterior = out;

            // Contabiliza os estímulos
            if (!rstn)
                resets++;
            else
                contagens++;

            // Aguarda a borda de subida
            @(posedge clk);

            // Modelo de referência independente
            if (!rstn)
                out_esperado = 4'd0;
            else
                out_esperado = out_esperado + 4'd1;

            // Aguarda a atualização do DUT
            #1;

            // Comparação automática
            if (out === out_esperado) begin

                acertos++;

                $display(
                    "PASS - Teste=%0d rstn=%b out=%d esperado=%d",
                    i, rstn, out, out_esperado
                );

            end
            else begin

                erros++;

                $display(
                    "FAIL - Teste=%0d rstn=%b out=%d esperado=%d",
                    i, rstn, out, out_esperado
                );

            end

            // Contabiliza transições de 15 para 0
            // com o reset desativado
            if (rstn &&
                (out_anterior === 4'd15) &&
                (out === 4'd0))

                retornos_zero++;

        end

        // Relatório consolidado
        $display("====================================");
        $display("RELATORIO FINAL");
        $display("====================================");

        $display("Total de estimulos: %0d", NUM_TESTES);
        $display("Total de acertos: %0d", acertos);
        $display("Total de erros: %0d", erros);

        $display("Ocorrencias de rstn=0: %0d", resets);
        $display("Ocorrencias de rstn=1: %0d", contagens);

        $display("Percentual de reset: %.2f%%",
                 100.0 * resets / NUM_TESTES);

        $display("Percentual de contagem: %.2f%%",
                 100.0 * contagens / NUM_TESTES);

        $display("Transicoes de 15 para 0: %0d",
                 retornos_zero);

        $display("Percentual de acertos: %.2f%%",
                 100.0 * acertos / NUM_TESTES);

        if (erros == 0)
            $display("VERIFICACAO APROVADA");
        else
            $display("VERIFICACAO REPROVADA");

        $display("====================================");

        $finish;

    end

endmodule