`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/10/2026 04:46:57 PM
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


module ula(
    input   wire            clk, rst, en,
    input   wire    [7:0]   A, B,
    input   wire    [2:0]   opcode,
    output  reg     [7:0]   result,     // registrado
    output  reg             carry,      // registrado
    output  wire            zero        // acompanha o result registrado
);

    // ===== Parte combinacional=====
    reg [7:0] result_comb;
    reg       carry_comb;

    always @(*) begin
        result_comb = 8'b0;             // valores padrão
        carry_comb  = 1'b0;

        case (opcode)
            3'b000 : {carry_comb, result_comb} = A + B;        // ADD
            3'b001 : {carry_comb, result_comb} = A - B;        // SUB (carry = borrow)
            3'b010 : result_comb               = A & B;        // AND
            3'b011 : result_comb               = A | B;        // OR
            3'b100 : result_comb               = A ^ B;        // XOR
            3'b101 : result_comb               = ~A;           // NOT A
            3'b110 : {carry_comb, result_comb} = {A, 1'b0};    // shift left
            3'b111 : result_comb               = A;            // passa A
        endcase
    end

    // ===== Parte sequencial=====
    always @(posedge clk) begin
        if (rst) begin
            result <= 8'b0;
            carry  <= 1'b0;
        end else if (en) begin
            result <= result_comb;
            carry  <= carry_comb;
        end
    end

    assign zero = (result == 8'b0);

endmodule
