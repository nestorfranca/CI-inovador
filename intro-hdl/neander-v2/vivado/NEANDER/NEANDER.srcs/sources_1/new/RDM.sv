`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/13/2026 01:16:59 PM
// Design Name: 
// Module Name: RDM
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


module RDM (
    input   logic           clk, rst,
    input   logic           carga_RDM, read,
    input   logic   [7:0]   RDM_mem_in, RDM_in,
    output  logic   [7:0]   RDM_mem_out, RDM_out
);
    logic [7:0] RDM;

    always_ff @(posedge clk) begin
        if (rst) begin
            RDM <= 8'b0;
        end            
        else if (read) begin
            RDM <= RDM_mem_in;
        end
        else if (carga_RDM) begin
            RDM <= RDM_in;
        end
    end

    assign RDM_out     = RDM;
    assign RDM_mem_out = RDM;
endmodule