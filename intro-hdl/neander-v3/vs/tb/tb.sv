`timescale 1ns/1ps

module tb();

  reg clk, rst;
  reg fim;
  integer i, j;

  top_level dut(.clk(clk), .rst(rst));

  wire [7:0] pc_v = dut.pc_inst.address_out_PC;
  wire [7:0] ac_v = dut.AC_out;
  wire [7:0] T    = dut.controler_inst.time_reg_;
  wire       N_v  = dut.ula_inst.N;
  wire       Z_v  = dut.ula_inst.Z;

  initial clk = 0;
  always #5 clk = ~clk;

  always @(negedge clk) begin
    if (rst === 1'b0 && T[0] === 1'b1 && !fim) begin
      $display("%t | PC=%h AC=%h N=%b Z=%b", $time, pc_v, ac_v, N_v, Z_v);
      if (dut.memory_inst.memory_array[pc_v] === 8'hF0) fim = 1;   // chegou no HLT
    end
  end

  initial begin
    $timeformat(-9, 0, " ns", 8);
    $dumpfile("neander.vcd");
    $dumpvars(0, tb);

    fim = 0;
    rst = 1;
    #1 $display("mem[0] = %h  mem[80] = %h", dut.memory_inst.memory_array[0], dut.memory_inst.memory_array[8'h80]);
    repeat (2) @(posedge clk);
    #2 rst = 0;

    wait (fim);
    repeat (20) @(posedge clk);
    @(negedge clk);

    $display("");
    $display("===== MEMORIA (hex) =====");
    $display("     00 01 02 03 04 05 06 07 08 09 0a 0b 0c 0d 0e 0f");
    for (i = 0; i < 16; i = i + 1) begin
      $write("%h:  ", i * 16);
      for (j = 0; j < 16; j = j + 1)
        $write("%h ", dut.memory_inst.memory_array[i*16 + j]);
      $write("\n");
    end

    $finish;
  end

  initial begin
    #50000;
    $display("TIMEOUT (PC=%h, T=%b)", pc_v, T);
    $finish;
  end

endmodule