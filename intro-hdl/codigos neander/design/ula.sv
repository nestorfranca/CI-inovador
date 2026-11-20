`timescale 1ns / 1ps

// Comentários explicativos adicionados sem alterar instruções, sinais ou estrutura do código.
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.11.2026 23:01:24
// Design Name: 
// Module Name: ula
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


// Unidade Lógica e Aritmética: seleciona uma operação de acordo com ULAop.
module ula (
    input   logic           clk, rst,
    input   logic           carga_NZ,
    input   logic   [7:0]   AC_in, RDM_in,
    input   logic   [2:0]   ULAop,
    output  logic           N, Z,
    output  logic   [7:0]   ULA_out
);
    
// Lógica combinacional: ULA_out é calculado continuamente a partir da operação e das entradas.
    always_comb begin : ULA_module
// Cada código de ULAop seleciona uma operação específica.
        case (ULAop)
            3'b001 : ULA_out = RDM_in;            /*Operação LDA - carrega em AC o valor da memória*/
            3'b010 : ULA_out = AC_in + RDM_in;    /*Operação ADD - soma o valor de AC com o valor de RDM_in*/
            3'b011 : ULA_out = AC_in | RDM_in;    /*Operação OR  - faz um ou bit a bit com valor de AC e de RDM_in*/
            3'b100 : ULA_out = AC_in & RDM_in;    /*Operação AND - faz um and bit a bit com valor de AC e de RDM_in*/
            3'b101 : ULA_out = ~AC_in;            /*Operação NOT - inverte o valor de AC*/
            3'b111 : ULA_out = AC_in - RDM_in;    /*Operação SUB - subtrai o valor de AC com o valor de RDM_in*/ //Nao implementado
            default: begin
                        ULA_out  = AC_in;       /*Caso o opcade seja invalido, mantém o valor de AC*/
                    end
        endcase
    end

// Bloco sequencial que armazena as flags de negativo (N) e zero (Z).
        // Sequencial
// As flags são atualizadas na borda de subida do clock.
    always_ff @( posedge clk ) begin : NZ_charge
        if (rst) begin
            Z <= 1'b0;                  /*Reseta Z*/
            N <= 1'b0;                  /*Reseta N*/
        end else if (carga_NZ) begin
            N <= ULA_out[7];            /*Carrega o bit mais significativo para N*/
            Z <= ~|ULA_out;             /*Compara se o resultado da ULA é zero*/    
        end
    end

endmodule
