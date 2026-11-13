`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/13/2026 01:17:37 PM
// Design Name: 
// Module Name: pc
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


module pc (
    input   logic           clk, rst,
    input   logic   [7:0]   address_RDM,
    input   logic           incre_PC, carga_PC,
    output  logic   [7:0]   address_out_PC
);
    
    always_ff @( posedge clk ) begin : pc_module 
        if (rst) begin
            address_out_PC <= 8'b0;
        end else if (carga_PC) begin
            address_out_PC <= address_RDM;
        end else if (incre_PC) begin
            address_out_PC <= address_out_PC + 8'd1;
        end /*else begin
            address_out_PC <= address_out_PC;
        end*/
    end

endmodule