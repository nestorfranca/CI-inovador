`timescale 1ns / 1ps

// Comentários explicativos adicionados sem alterar instruções, sinais ou estrutura do código.
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.11.2026 23:01:24
// Design Name: 
// Module Name: REM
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


// Registrador de Endereço da Memória: armazena o endereço que será usado pela memória.
module REM (
    input   logic           clk, rst,
    input   logic           carga_REM, sel,
    input   logic   [7:0]   address_pc, address_RDM,
    output  logic   [7:0]   address_out
);
    
// Barramento interno com o endereço selecionado entre PC e RDM.
    logic   [7:0]   address_in;

// sel escolhe a origem do endereço: RDM quando ativo, PC caso contrário.
    assign address_in = (sel) ? address_RDM : address_pc;

// O endereço é armazenado na borda de subida do clock.
    always_ff @( posedge clk ) begin : REM_module
// O reset limpa o endereço armazenado no REM.
        if (rst) begin
            address_out <= 8'b0; 
// carga_REM habilita a captura do endereço selecionado.
        end else if (carga_REM) begin
            address_out <= address_in;
        end
    end

endmodule