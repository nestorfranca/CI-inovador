`timescale 1ns/1ps

module tb;
    logic        clk = 0;
    logic        clk_1M;
    logic        reset = 1;
    logic [15:0] bits = 16'h0000;
    logic        sync_t = 0;
    logic        gatilho = 0;
    logic        TX, TX_n, sync;

    codificador_manchester dut (.*);

    // clock de 16 MHz: periodo 62,5 ns
    always #31.25 clk = ~clk;

    always_ff @(posedge clk)
        clk_1M <= ~dut.count[3];

    // TX e TX_n nunca podem estar altos juntos
    always @(posedge clk)
        if (TX && TX_n) $display("ERRO: TX e TX_n altos em %t", $time);

    // envia uma palavra: entradas mudam no negedge
    task automatic envia(input [15:0] dado, input tipo);
        @(negedge clk);
        bits = dado; sync_t = tipo; gatilho = 1;
        @(negedge clk);
        gatilho = 0;
        repeat (330) @(negedge clk);   // 320 ciclos da palavra + folga
    endtask

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars(0, tb);

        repeat (3) @(negedge clk);
        reset = 0;
        repeat (2) @(negedge clk);

        envia(16'hA5C3, 1);   // sync de comando/status
        envia(16'hA5C3, 0);   // sync de dado
        $finish;
    end
endmodule
