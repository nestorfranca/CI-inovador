`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.11.2026 23:01:24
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


// `include "time_reg.sv"
// `include "RDM.sv"
// `include "REM.sv"
// `include "AC.sv"
// `include "pc.sv"
// `include "memory.sv"
// `include "ula.sv"
// `include "controler.sv"
// `include "top_level.sv"

module top_level (
    input   logic   clk, rst_n,
    output  logic   led  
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
        .address_in(mem_address),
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
    
    always_ff @(posedge clk or negedge rst_n)
    if (!rst_n)                led <= 1'b0;
    else if (AC_out == 8'h08)  led <= 1'b1;

endmodule