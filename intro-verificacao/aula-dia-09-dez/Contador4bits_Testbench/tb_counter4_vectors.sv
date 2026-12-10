`timescale 1ns/1ps

module tb_counter;

    // Declaração dos sinais
    logic clk = 0;
    logic rstn;
    logic [3:0] out;

    // Resultado esperado
    logic [3:0] out_esperado;

    // Quantidade de casos de teste
    localparam NUM_TESTES = 25;

    // Memória de vetores de teste
    logic [4:0] test_vectors [0:NUM_TESTES-1];

    // Contadores
    int acertos = 0;
    int erros = 0;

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
        $dumpvars(0, tb_counter);

        $timeformat(-9, 0, " ns", 8);

        // Leitura dos vetores de teste
        $readmemb("test_vectors.txt", test_vectors);

        // Aplicação dos 25 vetores
        for (int i = 0; i < NUM_TESTES; i++) begin

            // Separa a entrada e a saída esperada
            {rstn, out_esperado} = test_vectors[i];

            // Aguarda a borda de subida do clock
            @(posedge clk);

            // Aguarda a atualização do DUT
            #1;

            // Comparação automática
            if (out === out_esperado) begin

                acertos++;

                $display(
                    "PASS - CT%02d Tempo=%0t rstn=%b out=%d esperado=%d",
                    i+1, $time, rstn, out, out_esperado
                );

            end
            else begin

                erros++;

                $display(
                    "FAIL - CT%02d Tempo=%0t rstn=%b out=%d esperado=%d",
                    i+1, $time, rstn, out, out_esperado
                );

            end

            // Aguarda a borda de descida
            @(negedge clk);

        end

        // Relatório consolidado
        $display("==================================");
        $display("RELATORIO FINAL - TEST VECTORS");
        $display("==================================");

        $display("Total de testes: %0d", NUM_TESTES);
        $display("Total de acertos: %0d", acertos);
        $display("Total de erros: %0d", erros);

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