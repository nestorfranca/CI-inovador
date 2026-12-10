`timescale 1ns/1ps

module tb_counter_assertions;

    logic clk = 0;
    logic rstn;
    logic [3:0] out;
    bit verificar = 1;

    // Instanciacao do DUT
    counter dut (
        .clk(clk),
        .rstn(rstn),
        .out(out)
    );

    // Geracao do clock
    always #5 clk = ~clk;

    // AS01 - Reset
    AS01: assert property (
        @(posedge clk)
        (verificar && !rstn) |=> (out == 4'd0)
    ) else $error("AS01: Erro no reset");

    // AS02 - Incremento em modulo 16
    AS02: assert property (
        @(posedge clk)
        (verificar && rstn) |=>
        (out == ($past(out) + 4'd1))
    ) else $error("AS02: Erro no incremento");

    // AS03 - Retorno de 15 para 0
    AS03: assert property (
        @(posedge clk)
        (verificar && rstn && out == 4'd15) |=>
        (out == 4'd0)
    ) else $error("AS03: Erro no retorno a zero");

    // AS04 - Manutencao do reset
    AS04: assert property (
        @(posedge clk)
        (!rstn && ($past(rstn) === 1'b0)) |->
        (out == 4'd0)
    ) else $error("AS04: Erro na manutencao do reset");

    // AS05 - Inicio da contagem
    AS05: assert property (
        @(posedge clk)
        (verificar && $rose(rstn) && out == 4'd0)
        |=> (out == 4'd1)
    ) else $error("AS05: Erro no inicio da contagem");

    // AS06 - Reset durante a contagem
    AS06: assert property (
        @(posedge clk)
        (verificar && !rstn && out != 4'd0) |=>
        (out == 4'd0)
    ) else $error("AS06: Erro no reset durante contagem");

    // AS07 - Ausencia de X e Z
    AS07: assert property (
        @(posedge clk)
        (!rstn) |=> always (!$isunknown(out))
    ) else $error("AS07: Saida apresenta X ou Z");

    // Geracao dos estimulos
    initial begin

        $dumpfile("dump.vcd");
        $dumpvars(0, tb_counter_assertions);

        $timeformat(-9, 0, " ns", 8);

        $monitor("Tempo=%0t clk=%b rstn=%b out=%d",
                 $time, clk, rstn, out);

        rstn = 0;

        #20  rstn = 1;
        #180 rstn = 0;
        #20  rstn = 1;
        #30;

        verificar = 0;

        @(posedge clk);
        #1;

        $finish;

    end

endmodule