`timescale 1ns/1ps

module tb ();
    logic clk = 0;
    logic reset = 1;
    logic [3:0] out;

    contador dut (.clk(clk), .reset(reset), .count(out));

    // clock de 16 MHz: periodo 62,5 ns, meio periodo 31,25 ns
    always #31.25 clk = ~clk;

    // imprime sempre que algum sinal mudar
    initial
        $monitor("time = %t | reset = %b | count = %d", $time, reset, out);

    initial begin
        repeat (3) @(posedge clk);   // reset por 3 ciclos
        reset = 0;
        repeat (40) @(posedge clk);  // 40 ciclos: da para ver a contagem dar a volta
        $finish;
    end
endmodule