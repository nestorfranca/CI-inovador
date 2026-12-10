`timescale 1ns/1ps

module tb_counter;

    // Declaração dos sinais
    logic clk = 0;
    logic rstn;
    logic [3:0] out;

    // Resultado esperado
    logic [3:0] out_esperado = 0;

    // Contadores de testes
    int testes = 0;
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

    // Geração dos estímulos
    initial begin

        $dumpfile("dump.vcd");
        $dumpvars(0, tb_counter);

        $timeformat(-9, 0, " ns", 8);

        // CT??
        rstn = 0;

        // CT??
        #20 rstn = 1;

        // CT??
        #180 rstn = 0;

        // CT??
        #20 rstn = 1;

        #30;

        // Relatório final
        $display("==============================");
        $display("Total de testes: %0d", testes);
        $display("Total de acertos: %0d", acertos);
        $display("Total de erros: %0d", erros);
        $display("==============================");

        $finish;

    end

    // Modelo de referência e verificação automática
    always @(posedge clk) begin

        // Calcula o resultado esperado
        if (!rstn)
            out_esperado = 0;
        else
            out_esperado = out_esperado + 1;

        // Aguarda a atualização da saída do DUT
        #1;

        testes++;

        // Compara o resultado obtido com o esperado
        if (out === out_esperado) begin

            acertos++;

            $display("PASS - CT%02d Tempo=%0t rstn=%b out=%d esperado=%d",
                     testes, $time, rstn, out, out_esperado);

        end
        else begin

            erros++;

            $display("FAIL - CT%02d Tempo=%0t rstn=%b out=%d esperado=%d",
                     testes, $time, rstn, out, out_esperado);

        end

    end

endmodule