`timescale 1ns/1ps

module tb_counter;

    // Declaração dos sinais
    logic clk = 0;
    logic rstn;
    logic [3:0] out;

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

        // Configuração e monitoramento
        $timeformat(-9, 0, " ns", 8);
        $monitor("Tempo=%0t clk=%b rstn=%b out=%d",
                 $time, clk, rstn, out);

        // CT??
        rstn = 0;

        // CT??
        #20 rstn = 1;

        // CT??
        #180 rstn = 0;

        // CT??
        #20 rstn = 1;

        // Finalização da simulação
        #30 $finish;

    end

endmodule