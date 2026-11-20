`timescale 1ns / 1ps

// Comentários explicativos adicionados sem alterar instruções, sinais ou estrutura do código.
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.11.2026 23:01:24
// Design Name: 
// Module Name: time_reg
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


// Registrador de tempo implementado como um contador em anel de 8 posições.
module time_reg(
    input   wire            clk, goto, en,
    output  reg     [7:0]   reg_out
);

// Avança o estado do registrador somente na borda de subida do clock.
    always @(posedge clk) begin
// Quando en está ativo, atualiza os bits do registrador.
        if (en) begin
// O bit 0 recebe goto ou a realimentação do bit 7, reiniciando/avançando a sequência.
            reg_out[0]   <= goto | reg_out[7];                 // topo: OR com a realimentação
// Os demais bits recebem o bit anterior, bloqueados quando goto está ativo.
            reg_out[7:1] <= reg_out[6:0] & {7{~goto}};         // demais: AND com NOT goto
        end
    end

endmodule
