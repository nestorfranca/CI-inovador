`timescale 1ns/1ps

module counter_tb ();

    logic       clk  = 0;
    logic       rstn;      // começa em reset
    logic [3:0] out;

    counter dut (.clk(clk), .rstn(rstn), .out(out));

    always #5 clk = ~clk;      // período de 10 ns

    initial begin
        $timeformat(-9, 0, " ns", 8);
        // $display("time = %t | rstn = %b | counter = %d", $time, rstn, out);

        rstn = 1'b0;

        repeat (2) @(posedge clk);
        @(negedge clk);
        rstn = 1;
        repeat (18) @(posedge clk);
        @(negedge clk);
        rstn = 0;
        repeat (2) @(posedge clk);
        @(negedge clk);
        rstn = 1;
        repeat (3) @(posedge clk);
        @(posedge clk);

        $finish;
    end

    always #10 $display("time = %t | rstn = %b | counter = %d", $time, rstn, out);

endmodule