// `timescale 1ns/1ps

// module tb();

//   // Inputs
//   reg [7:0] A;
//   reg [7:0] B;
//   reg [2:0] S;
//   reg M;
//   reg [7:0] F;

//   // Outputs
//   wire [7:0] data_out;

//   // Instantiate the Unit Under Test (UUT)
//   ula dut_ula (
//     .A(A),
//     .B(B),
//     .S(S),
//     .M(M),
//     .F(F)
//   );

//   initial begin
//     // Initialize Inputs
//     A = 8'b00000000;
//     B = 8'b00000000;    

//     // Finish simulation
//     #20 $finish;
//   end

// endmodule

`timescale 1ns/1ps

module ula_tb;

    // Sinais de entrada
    logic M;
    logic [2:0] S;
    logic [7:0] A, B;

    // Sinal de saida
    logic [7:0] F;

    // Contadores de testes
    int total = 0;
    int passou = 0;
    int falhou = 0;

    // Instanciação do dut
    ula dut (
        .M(M),
        .S(S),
        .A(A),
        .B(B),
        .F(F)
    );

    // Task para aplicacao e verificacao dos testes
    task automatic check(
        input string test_name,
        input logic [2:0] S_test,
        input logic [7:0] A_test,
        input logic [7:0] B_test,
        input logic [7:0] expected_F,
        input logic M_test
        );
    
        // Aplicação dos estimulos
        M = M_test;
        S = S_test;
        A = A_test;
        B = B_test;

        // Aguarda estabilização das saidas
        #10;

        total++;

        // Comparação automatica
        if (F == expected_F) begin
            passou++;
            $display("\033[32m[PASSOU]\033[0m %s", test_name);
        end
        else begin
            falhou++;
            $display("\033[1;31m[FALHOU]\033[0m\033[0m %s", test_name);
            $display("   \033[1;31m├>\033[0m A = %h, B = %h", A, B);
            $display("   \033[1;31m├>\033[0m Resultado obtido:   %h", F);
            $display("   \033[1;31m└>\033[0m Resultado esperado: %h", expected_F);
        end
    endtask 

    initial begin
        
        // Geracao do arquivo de formas de onda
        $dumpfile("ula.vcd");
        $dumpvars(0, ula_tb);

        $display("========================");
        $display("INICIO DA VERIFICACAO");
        $display("========================");
        /* 
        
        check("NOME DO TESTE",
            S, 
            A, B,
            F, M
        );
        
        */

        // =========================
        //          M = 0
        // =========================

        check("CT01 - Soma",
            3'b000, 
            8'd10, 8'd2,
            8'd12, 0
        );
        
        check("CT02.1 - Subtracao (A > B)",
            3'b001, 
            8'd10, 8'd2,
            8'd8, 0
        );
        
        check("CT02.2 - Subtracao (A < B)",
            3'b001, 
            8'd2, 8'd3,
            8'd255, 0
        );
        
        check("CT03 - Multiplicacao",
            3'b010, 
            8'd2, 8'd3,
            8'd6, 0
        );

        check("CT04.1 - Divisao (A / B) => (A > B)",
            3'b011, 
            8'd6, 8'd3,
            8'd2, 0
        );

        check("CT04.2 - Divisao (A / B) => (A < B)", // Divisao inteira
            3'b011, 
            8'd3, 8'd6,
            8'd0, 0
        );

        check("CT04.3 - Divisao (A / B) => (B = 0)",
            3'b011, 
            8'd3, 8'd0,
            8'd0, 0
        );

        check("CT05 - A - 1",
            3'b100, 
            8'd4, 8'd0,
            8'd3, 0
        );

        check("CT06 - B - 1",
            3'b101, 
            8'd0, 8'd3,
            8'd2, 0
        );

        check("CT07 - A + ~B",
            3'b110, 
            8'b0000_0100, 8'b1111_1011,
            8'd8, 0
        );

        check("CT08 - ~A + B",
            3'b111, 
            8'b1111_1101, 8'b0000_0010,
            8'd4, 0
        );

        // ========================
        //          M = 1
        // ========================

        check("CT09 - ~A",
            3'b000, 
            8'b1111_1101, 8'd0,
            8'b0000_0010, 1
        );

        check("CT10 - ~(A | B)",
            3'b001, 
            8'b0000_0100, 8'b0000_0100, // 0000_1000
            8'b1111_1011, 1
        );

        check("CT11 - ~(A & B)",
            3'b010, 
            8'b0000_0100, 8'b0000_0100, // 0000_0100
            8'b1111_1011, 1
        );

        check("CT12 - ~(A ^ B)",
            3'b011, 
            8'b0000_0100, 8'b0000_0010, // 0000_0110
            8'b1111_1001, 1
        );

        check("CT13 - A & B",
            3'b100, 
            8'b0000_0100, 8'b0000_0100, // 0000_0100
            8'b0000_0100, 1
        );
        
        check("CT14 - A | B",
            3'b101, 
            8'b0000_0110, 8'b0000_0101, // 0000_0111
            8'b0000_0111, 1
        );
        
        check("CT15 - A ^ B",
            3'b110, 
            8'b0000_0110, 8'b0000_0101, // 0000_0011
            8'b0000_0011, 1
        );
        
        check("CT16 - ~B",
            3'b111, 
            8'b0000_0000, 8'b0000_0101, // 0000_0011
            8'b1111_1010, 1
        );

        // ========================
        //     Relatório final
        // ========================

        $display("========================");
        $display("RELATORIO FINAL");
        $display("Total de testes : %0d", total);
        $display("Testes aprovados: %0d", passou);
        $display("Testes reprovados: %0d", falhou);
        $display("========================");

        if (falhou == 0)
            $display("VERIFICACAO APROVADA");
        else
            $fatal(1, "VERIFICACAO REPROVADA");

        $finish;
    end
endmodule