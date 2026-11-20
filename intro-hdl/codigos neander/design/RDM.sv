`timescale 1ns / 1ps

// Comentários explicativos adicionados sem alterar instruções, sinais ou estrutura do código.
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.11.2026 23:01:24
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


// Registrador de Dados da Memória: mantém dados lidos da memória ou enviados para escrita.
module RDM (
    input   logic           clk, rst,
    input   logic           carga_RDM, read,
    input   logic   [7:0]   RDM_mem_in, RDM_in,
    output  logic   [7:0]   RDM_mem_out, RDM_out
);
// Registrador interno de 8 bits que armazena o conteúdo do RDM.
    logic [7:0] RDM;

// Atualiza o registrador na borda de subida do clock.
    always_ff @(posedge clk) begin
// O reset tem prioridade e limpa o conteúdo do registrador.
        if (rst) begin
            RDM <= 8'b0;
        end            
// Quando read está ativo, captura o dado vindo da memória.
        else if (read) begin
            RDM <= RDM_mem_in;
        end
// Caso não esteja lendo, carga_RDM permite capturar o dado de entrada (por exemplo, do AC).
        else if (carga_RDM) begin
            RDM <= RDM_in;
        end
    end

// Disponibiliza o conteúdo armazenado tanto para o barramento interno quanto para a entrada da memória.
    assign RDM_out     = RDM;
    assign RDM_mem_out = RDM;
endmodule
