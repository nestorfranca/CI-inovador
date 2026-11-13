`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/13/2026 01:18:21 PM
// Design Name: 
// Module Name: time_reg
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module time_reg(
    input   wire            clk, goto, en,
    output  reg     [7:0]   reg_out
);

    always @(posedge clk) begin
        if (en) begin
            reg_out[0]   <= goto | reg_out[7];                 // topo: OR com a realimentação
            reg_out[7:1] <= reg_out[6:0] & {7{~goto}};         // demais: AND com NOT goto
        end
    end

endmodule
/*
t <= 8'b1; => 0000_0001

t0 <= t7;
t1 <= t0;
t2 <= t1;
t3 <= t2;
t4 <= t3;
t5 <= t4;
t6 <= t5;
t7 <= t6;*/