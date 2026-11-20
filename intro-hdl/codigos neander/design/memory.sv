`timescale 1ns / 1ps

// Comentários explicativos adicionados sem alterar instruções, sinais ou estrutura do código.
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


// Interface com a memória de bloco (BRAM) gerada pelo Vivado.
module memory (
    input   logic           clk, write,
    input   logic   [7:0]   address_in, mem_in_RDM,
    output  logic   [7:0]   mem_out_RDM
);

// Clock invertido para acionar a porta de clock da BRAM na fase oposta.
    logic clk_neg;
// Gera o complemento do clock de entrada.
    assign clk_neg = ~clk;
    
// Instância da BRAM: write habilita escrita, address_in seleciona o endereço,
    // mem_in_RDM fornece o dado de escrita e mem_out_RDM recebe o dado lido.
    blk_mem_gen_0 bram_inst (
        .clka  (clk_neg),
        .wea   (write),
        .addra (address_in),
        .dina  (mem_in_RDM),
        .douta (mem_out_RDM)
    );

endmodule
