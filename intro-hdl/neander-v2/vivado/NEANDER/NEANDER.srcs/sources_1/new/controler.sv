`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/13/2026 01:14:37 PM
// Design Name: 
// Module Name: controler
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


module controler (
    input   logic           clk, rst,
    input   logic           N, Z,
    input   logic   [7:0]   RDM_instruction,
    output  logic   [2:0]   ULAop,
    output  logic           carga_REM, incre_PC, sel, carga_RDM,
    output  logic           read, write,
    output  logic           carga_AC, carga_NZ, carga_PC          
);

    // Registrador de tempo (RT)
    logic    [7:0]    time_reg_;
    logic             goto, carga_RI;
    logic             en_ring;

    time_reg time_reg_inst (
        .clk(clk),
        .goto(goto),
        .en(en_ring),
        .reg_out(time_reg_)
    );

    assign carga_RI = time_reg_[2];

    // Registrador de instruções (RI)
    logic   [3:0]    instruction_reg;
    always_ff @(posedge clk) begin : RI
        if (rst) begin
            instruction_reg <= 4'b0;
        end else if (carga_RI) begin
            instruction_reg <= RDM_instruction[7:4];
        end
    end

        // bit's de estado 
    logic STA, LDA, ADD, SUB, OR, AND, NOT, JMP, JN, JZ, NOP, HLT;

    assign NOP = (instruction_reg == 4'b0000);
    assign STA = (instruction_reg == 4'b0001);
    assign LDA = (instruction_reg == 4'b0010);
    assign ADD = (instruction_reg == 4'b0011);
    assign OR  = (instruction_reg == 4'b0100);
    assign AND = (instruction_reg == 4'b0101);
    assign NOT = (instruction_reg == 4'b0110);
    assign SUB = (instruction_reg == 4'b0111);
    assign JMP = (instruction_reg == 4'b1000);
    assign JN  = (instruction_reg == 4'b1001);
    assign JZ  = (instruction_reg == 4'b1010);
    assign HLT = (instruction_reg == 4'b1111);

    assign en_ring = ~( HLT & time_reg_[3] ) | rst;

    // bits de controle
    logic ULA_Y, ULA_ADD, ULA_OR, ULA_AND, ULA_NOT, ULA_SUB;

    /*// Grupo das instruções que acessam um operando na memória
    logic MEM = STA | LDA | ADD | SUB | OR | AND;
    // Saltos tomados
    logic JUMP = JMP | (JN & N) | (JZ & Z);*/
    logic MEM, JUMP;
    assign MEM  = STA | LDA | ADD | SUB | OR | AND;
    assign JUMP = JMP | (JN & N) | (JZ & Z);

    // Sinais de controle
    assign carga_REM = time_reg_[0] | time_reg_[3] & ( MEM | JUMP ) | time_reg_[5] &( MEM );
    assign incre_PC  = time_reg_[1] | time_reg_[4] & ( MEM ) | time_reg_[3] & ( JN & ~N | JZ & ~Z );
    assign sel       = time_reg_[5] & MEM;
    assign carga_RDM = time_reg_[6] & STA;
    assign read      = time_reg_[1] | time_reg_[4] & ( MEM | JUMP ) | time_reg_[6] & (LDA | ADD | SUB | OR | AND);
    assign write     = time_reg_[7] & STA;

    // Operações que usam a ULA
    assign ULA_Y     = time_reg_[7] & LDA;
    assign ULA_ADD   = time_reg_[7] & ADD;
    assign ULA_OR    = time_reg_[7] & OR; 
    assign ULA_AND   = time_reg_[7] & AND;
    assign ULA_NOT   = time_reg_[3] & NOT;
    assign ULA_SUB   = time_reg_[7] & SUB;


    assign carga_AC  = time_reg_[7] & ( LDA | ADD | SUB | OR | AND ) | time_reg_[3] & NOT;
    assign carga_NZ  = time_reg_[7] & ( LDA | ADD | SUB | OR | AND ) | time_reg_[3] & NOT;
    assign carga_PC  = time_reg_[5] & JUMP;
    
    // Reinicia o contador em anel
    assign goto      = time_reg_[7] & ( MEM ) | time_reg_[3] & ( NOP | NOT | JN & ~N | JZ & ~Z ) | time_reg_[5] & ( JUMP ) | rst;
    
    // Habilita a operação na ULA
    always @(*) begin
        case (1'b1)
            ULA_Y   : ULAop = 3'b001;   /*LDA*/
            ULA_ADD : ULAop = 3'b010;   /*ADD*/
            ULA_OR  : ULAop = 3'b011;   /*OR */
            ULA_AND : ULAop = 3'b100;   /*AND*/
            ULA_NOT : ULAop = 3'b101;   /*NOT*/
            ULA_SUB : ULAop = 3'b111;   /*SUB*/
            default : ULAop = 3'b000;   // Default case
        endcase
    end
    
endmodule