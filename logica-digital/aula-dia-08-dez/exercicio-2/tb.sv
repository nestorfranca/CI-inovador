`timescale 1ns/10ps
module tb;
    logic  clk = 0, reset = 1, w = 0;
    logic  [15:0] d = 0;
    reg  [9:0] a_reg = 0;
    wire [9:0] a;
    assign a = a_reg;
    wire [15:0] q;
    integer     i, erros = 0;
    logic  [9:0]  end_teste [0:7];

    SPRAM1024X8 dut (.clk(clk), .reset(reset), .w(w), .d(d), .a(a), .q(q));

    always #5 clk = ~clk;

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars(0, tb);
        end_teste[0] = 0;   end_teste[1] = 255;
        end_teste[2] = 256; end_teste[3] = 511;
        end_teste[4] = 512; end_teste[5] = 767;
        end_teste[6] = 768; end_teste[7] = 1023;

        repeat (110) @(negedge clk);
        reset = 0;

        // escritas
        for (i = 0; i < 8; i = i + 1) begin
            @(negedge clk);
            w = 1; a_reg = end_teste[i]; d = 16'hA500 + i * 16'h0111;
        end

        // leituras
        for (i = 0; i < 8; i = i + 1) begin
            @(negedge clk);
            w = 0; a_reg = end_teste[i];
            @(negedge clk);
            if (q !== 16'hA500 + i * 16'h0111) erros = erros + 1;
            $display("a=%0d q=%h", a, q);
        end

        $display("Fim: %0d erro(s)", erros);
        $finish;
    end
endmodule