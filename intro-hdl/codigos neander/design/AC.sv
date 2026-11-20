`timescale 1ns / 1ps

// Comentários explicativos adicionados sem alterar instruções, sinais ou estrutura do código.
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.11.2026 23:01:24
// Design Name: 
// Module Name: AC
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


// Acumulador: registrador de 8 bits usado para armazenar dados e resultados da ULA.
module AC (
    input   logic           clk, rst,
    input   logic           carga_AC,
    input   logic   [7:0]   data_in_AC,
    output  logic   [7:0]   data_out_AC
);

// Atualiza o acumulador na borda de subida do clock.
    always_ff @(posedge clk ) begin : AC_module
// O reset limpa o conteúdo do acumulador.
        if (rst) begin
            data_out_AC <= 8'b0;             /*Reseta o valor de AC*/
// carga_AC habilita a gravação do dado recebido na entrada do acumulador.
        end else if (carga_AC) begin
            data_out_AC <= data_in_AC;          /*Carrega o resultado da ULA em AC*/
        end
    end
    
endmodule
