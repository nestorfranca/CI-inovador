`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/13/2026 01:19:46 PM
// Design Name: 
// Module Name: top_level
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


module top_level (
    input   logic         clk, rst_n,
    output  logic         led,
    output  logic [7:0]   ac_out,
    output  logic [6:0]   pc_out
);

    logic rst;

    // Converte reset ativo baixo para ativo alto
    assign rst = ~rst_n;

    logic carga_REM, incre_PC, sel, carga_RDM, read, write;
    logic carga_AC, carga_NZ, carga_PC, N, Z;
    logic [2:0] ULAop;
    //logic [7:0] RDM, AC, PC;
    
    // RDM
    logic   [7:0]   mem_data_out, mem_data_in, data_RDM;
    
    // AC
    logic   [7:0]   AC_out;

    // ULA
    logic   [7:0]   result_ULA;

    // memory
    logic   [7:0]   mem_address;

    // pc
    logic   [7:0]   next_address;

    logic [7:0] bram_addr;
    assign bram_addr = carga_REM ? (sel ? data_RDM : next_address) : mem_address;

    controler controler_inst (
        .clk(clk), 
        .rst(rst), 
        .N(N), 
        .Z(Z), 
        .RDM_instruction(data_RDM), 
        .ULAop(ULAop),
        .carga_REM(carga_REM), 
        .incre_PC(incre_PC), 
        .sel(sel), 
        .carga_RDM(carga_RDM),
        .read(read), 
        .write(write), 
        .carga_AC(carga_AC), 
        .carga_NZ(carga_NZ), 
        .carga_PC(carga_PC)
    );

    memory memory_inst (
        .clk(clk), 
        .write(write),
        .address_in(bram_addr),
        .mem_in_RDM(mem_data_in), 
        .mem_out_RDM(mem_data_out)
    );

    REM REM_inst (
        .clk(clk),
        .rst(rst),
        .carga_REM(carga_REM),
        .sel(sel),
        .address_pc(next_address),
        .address_RDM(data_RDM),
        .address_out(mem_address)
    );

    RDM RDM_inst (
        .clk(clk),
        .rst(rst),
        .read(read),
        .carga_RDM(carga_RDM),
        .RDM_mem_in(mem_data_out),
        .RDM_mem_out(mem_data_in),
        .RDM_in(AC_out),          // era .RDM_in(data_RDM)  -> dado do AC
        .RDM_out(data_RDM)        // era .RDM_out(AC_out)   -> valor do RDM
    );

    AC AC_inst (
        .clk(clk),
        .rst(rst),
        .carga_AC(carga_AC),
        .data_in_AC(result_ULA),
        .data_out_AC(AC_out)
    );

    pc pc_inst (
        .clk(clk), 
        .rst(rst), 
        .incre_PC(incre_PC), 
        .carga_PC(carga_PC),
        .address_RDM(data_RDM), 
        .address_out_PC(next_address)
    );

    ula ula_inst (                     
        .clk(clk), 
        .rst(rst),  
        .ULAop(ULAop),
        .carga_NZ(carga_NZ),
        .N(N),
        .Z(Z),
        .RDM_in(data_RDM), 
        .AC_in(AC_out),
        .ULA_out(result_ULA) 
    );
    
    assign ac_out = AC_out;
    assign pc_out = next_address[6:0];
    assign led    = (AC_out == 8'h08);
endmodule