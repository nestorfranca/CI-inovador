`timescale 1ns / 1ps

module tb_top_level;

    logic clk, rst;
    logic led;

    top_level dut (.clk(clk), .rst_n(rst), .led(led));

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $timeformat(-9, 0, " ns", 8);
        rst = 0;
        #200;                    // espera o GSR da netlist (100 ns) com folga
        @(posedge clk);
        #2 rst = 1;

        #2000;
        $display("fim: led = %b", led);
        $finish;
    end

    always @(led)
        $display("%t | led = %b", $time, led);

endmodule