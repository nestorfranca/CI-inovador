`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.11.2026 23:01:24
// Design Name: 
// Module Name: REM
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


module REM (
    input   logic           clk, rst,
    input   logic           carga_REM, sel,
    input   logic   [7:0]   address_pc, address_RDM,
    output  logic   [7:0]   address_out
);
    
    logic   [7:0]   address_in;

    assign address_in = (sel) ? address_RDM : address_pc;

    always_ff @( posedge clk ) begin : REM_module
        if (rst) begin
            address_out <= 8'b0; 
        end else if (carga_REM) begin
            address_out <= address_in;
        end
    end

endmodule