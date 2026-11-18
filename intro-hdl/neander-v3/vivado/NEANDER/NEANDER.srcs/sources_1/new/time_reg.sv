`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.11.2026 23:01:24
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
