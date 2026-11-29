`timescale 1ns/1ps

module tb();

  // Inputs
  reg [7:0] A;
  reg [7:0] B;
  reg [2:0] S;
  reg M;
  reg [7:0] F;

  // Outputs
  wire [7:0] data_out;

  // Instantiate the Unit Under Test (UUT)
  ula dut_ula (
    .A(A),
    .B(B),
    .S(S),
    .M(M),
    .F(F)
  );

  initial begin
    // Initialize Inputs
    A = 8'b00000000;
    B = 8'b00000000;    

    // Finish simulation
    #20 $finish;
  end

endmodule