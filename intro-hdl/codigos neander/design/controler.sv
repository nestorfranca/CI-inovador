`timescale 1ns / 1ps

// Comentários explicativos adicionados sem alterar instruções, sinais ou estrutura do código.
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.11.2026 23:01:24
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


// Unidade de controle: decodifica a instrução e coordena as etapas de execução.
module controler (
    input   logic           clk, rst,
    input   logic           N, Z,
    input   logic   [7:0]   RDM_instruction,
    output  logic   [2:0]   ULAop,
    output  logic           carga_REM, incre_PC, sel, carga_RDM,
    output  logic           read, write,
    output  logic           carga_AC, carga_NZ, carga_PC          
);

// O registrador de tempo define a etapa/ciclo atual da execução da instrução.
    // Registrador de tempo (RT)
    logic    [7:0]    time_reg_;
    logic             goto, carga_RI;
    logic             en_ring;

// Instância do registrador de tempo que gera a sequência de estados temporais.
    time_reg time_reg_inst (
        .clk(clk),
        .goto(goto),
        .en(en_ring),
        .reg_out(time_reg_)
    );

// A etapa indicada pelo bit 2 habilita o carregamento do registrador de instruções.
    assign carga_RI = time_reg_[2];

// O RI guarda o campo de opcode (4 bits mais significativos do dado recebido).
    // Registrador de instruções (RI)
    logic   [3:0]    instruction_reg;
    always_ff @(posedge clk) begin : RI
        if (rst) begin
            instruction_reg <= 4'b0;
        end else if (carga_RI) begin
            instruction_reg <= RDM_instruction[7:4];
        end
    end

// Sinais de decodificação: cada um indica se o opcode corresponde a uma instrução.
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

// O registrador de tempo é habilitado enquanto a execução não estiver parada em HLT; o reset também libera a sequência.
    assign en_ring = ~( HLT & time_reg_[3] ) | rst;

// Sinais intermediários que identificam a operação que a ULA deve executar.
    // bits de controle
    logic ULA_Y, ULA_ADD, ULA_OR, ULA_AND, ULA_NOT, ULA_SUB;

    /*// Grupo das instruções que acessam um operando na memória
    logic MEM = STA | LDA | ADD | SUB | OR | AND;
    // Saltos tomados
    logic JUMP = JMP | (JN & N) | (JZ & Z);*/
// MEM identifica instruções que acessam operando na memória; JUMP identifica saltos que devem ocorrer.
    logic MEM, JUMP;
    assign MEM  = STA | LDA | ADD | SUB | OR | AND;
    assign JUMP = JMP | (JN & N) | (JZ & Z);

// Combinações dos estados temporais e das instruções para comandar os blocos do processador.
    // Sinais de controle
    assign carga_REM = time_reg_[0] | time_reg_[3] & ( MEM | JUMP ) | time_reg_[5] &( MEM );
    assign incre_PC  = time_reg_[1] | time_reg_[4] & ( MEM ) | time_reg_[3] & ( JN & ~N | JZ & ~Z );
    assign sel       = time_reg_[5] & MEM;
    assign carga_RDM = time_reg_[6] & STA;
    assign read      = time_reg_[1] | time_reg_[4] & ( MEM | JUMP ) | time_reg_[6] & (LDA | ADD | SUB | OR | AND);
    assign write     = time_reg_[7] & STA;

// Decodifica em qual etapa cada instrução solicita uma operação da ULA.
    // Operações que usam a ULA
    assign ULA_Y     = time_reg_[7] & LDA;
    assign ULA_ADD   = time_reg_[7] & ADD;
    assign ULA_OR    = time_reg_[7] & OR; 
    assign ULA_AND   = time_reg_[7] & AND;
    assign ULA_NOT   = time_reg_[3] & NOT;
    assign ULA_SUB   = time_reg_[7] & SUB;


// Habilita a escrita do resultado da ULA no acumulador.
    assign carga_AC  = time_reg_[7] & ( LDA | ADD | SUB | OR | AND ) | time_reg_[3] & NOT;
    assign carga_NZ  = time_reg_[7] & ( LDA | ADD | SUB | OR | AND ) | time_reg_[3] & NOT;
    assign carga_PC  = time_reg_[5] & JUMP;
    
// goto faz o registrador de tempo retornar ao início da sequência de microetapas.
    // Reinicia o contador em anel
    assign goto      = time_reg_[7] & ( MEM ) | time_reg_[3] & ( NOP | NOT | JN & ~N | JZ & ~Z ) | time_reg_[5] & ( JUMP ) | rst;
    
// Codifica a operação selecionada no barramento ULAop.
    // Habilita a operação na ULA
// Lógica combinacional de seleção do código de operação da ULA.
    always @(*) begin
// Estilo de seleção por condições: a primeira condição verdadeira define ULAop.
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
