`timescale 1ns / 1ps

// Comentários explicativos adicionados sem alterar instruções, sinais ou estrutura do código.
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.11.2026 23:01:24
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


// Contador de programa: mantém o endereço da próxima instrução.
module pc (
    input   logic           clk, rst,
    input   logic   [7:0]   address_RDM,
    input   logic           incre_PC, carga_PC,
    output  logic   [7:0]   address_out_PC
);
    
// Atualização síncrona do PC na borda de subida do clock.
    always_ff @( posedge clk ) begin : pc_module 
// O reset limpa o contador de programa.
        if (rst) begin
            address_out_PC <= 8'b0;
// carga_PC carrega no PC um endereço recebido pelo RDM.
        end else if (carga_PC) begin
            address_out_PC <= address_RDM;
// incre_PC incrementa o endereço atual em uma unidade.
        end else if (incre_PC) begin
            address_out_PC <= address_out_PC + 8'd1;
        end /*else begin
            address_out_PC <= address_out_PC;
        end*/
    end

endmodule
