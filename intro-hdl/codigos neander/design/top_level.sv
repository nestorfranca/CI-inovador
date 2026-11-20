`timescale 1ns / 1ps

// Comentários explicativos adicionados sem alterar instruções, sinais ou estrutura do código.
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

// Módulo de nível superior: interliga o processador e seus blocos internos.
module top_level (
    input   logic   clk, rst_n,
    output  logic   led  
);
 
// Sinal interno de reset, convertido para nível ativo alto.
    logic rst;
    // Converte reset ativo baixo para ativo alto
    assign rst = ~rst_n;

// Sinais de controle gerados pela unidade de controle para comandar os registradores e a memória.
    logic carga_REM, incre_PC, sel, carga_RDM, read, write;
    logic carga_AC, carga_NZ, carga_PC, N, Z;
    logic [2:0] ULAop;
    //logic [7:0] RDM, AC, PC;
    
// Barramentos relacionados ao Registrador de Dados da Memória (RDM).
    // RDM
    logic   [7:0]   mem_data_out, mem_data_in, data_RDM;
    
// Barramento de saída do Acumulador (AC).
    // AC
    logic   [7:0]   AC_out;

// Barramento com o resultado produzido pela Unidade Lógica e Aritmética (ULA).
    // ULA
    logic   [7:0]   result_ULA;

// Endereço usado para acessar a memória.
    // memory
    logic   [7:0]   mem_address;

// Próximo endereço fornecido pelo contador de programa (PC).
    // pc
    logic   [7:0]   next_address;

// Instância da unidade de controle: decodifica a instrução e gera os sinais de controle.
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

// Instância da memória: recebe endereço e dados e fornece o dado lido.
    memory memory_inst (
        .clk(clk), 
        .write(write),
        .address_in(mem_address),
        .mem_in_RDM(mem_data_in), 
        .mem_out_RDM(mem_data_out)
    );

// Instância do registrador de endereço da memória (REM).
    REM REM_inst (
        .clk(clk),
        .rst(rst),
        .carga_REM(carga_REM),
        .sel(sel),
        .address_pc(next_address),
        .address_RDM(data_RDM),
        .address_out(mem_address)
    );

// Instância do registrador de dados da memória (RDM).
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

// Instância do acumulador, que armazena resultados da ULA.
    AC AC_inst (
        .clk(clk),
        .rst(rst),
        .carga_AC(carga_AC),
        .data_in_AC(result_ULA),
        .data_out_AC(AC_out)
    );

// Instância do contador de programa (PC).
    pc pc_inst (
        .clk(clk), 
        .rst(rst), 
        .incre_PC(incre_PC), 
        .carga_PC(carga_PC),
        .address_RDM(data_RDM), 
        .address_out_PC(next_address)
    );

// Instância da ULA, responsável pelas operações aritméticas e lógicas.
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
    
// Atualiza o LED na borda de subida do clock e também reage à borda de descida do reset ativo baixo.
    always_ff @(posedge clk or negedge rst_n)
    if (!rst_n)                led <= 1'b0;
    else if (AC_out == 8'h08)  led <= 1'b1;

endmodule