`timescale 1ns / 1ps

module tb_top_level;

    logic clk, rst_n, led;

    top_level dut (
        .clk   (clk),
        .rst_n (rst_n),
        .led   (led)
    );

    // Clock de 100 MHz
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        rst_n = 0;
        #100;
        repeat (3) @(posedge clk);
        @(negedge clk);
        rst_n = 1;

        repeat (500) @(posedge clk);

        $display("led = %b", led);
        $finish;
    end

endmodule