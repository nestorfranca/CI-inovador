`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.11.2026 23:01:24
// Design Name: 
// Module Name: memory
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


module memory (
    input   logic           clk, write,
    input   logic   [7:0]   address_in, mem_in_RDM,
    output  logic   [7:0]   mem_out_RDM
);

    logic clk_neg;
    assign clk_neg = ~clk;
    
    blk_mem_gen_0 bram_inst (
        .clka  (clk_neg),
        .wea   (write),
        .addra (address_in),
        .dina  (mem_in_RDM),
        .douta (mem_out_RDM)
    );

endmodule
