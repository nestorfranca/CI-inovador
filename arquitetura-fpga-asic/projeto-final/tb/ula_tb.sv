`timescale 1ns/1ps

module ula_tb;

    // Cores ANSI para o terminal
    localparam string VERDE    = "\033[32m";
    localparam string VERMELHO = "\033[1;31m";
    localparam string RESET    = "\033[0m";

    // Sinais conectados a ULA
    logic [7:0] A, B;
    logic       M;
    logic [2:0] S;
    logic [7:0] F;

    // Contadores de testes
    int total  = 0;
    int passou = 0;
    int falhou = 0;

    // DUT
    ula dut (
        .A(A),
        .B(B),
        .M(M),
        .S(S),
        .F(F)
    );

    // Aplica as entradas, aguarda e compara a saida com o esperado.
    // Ordem dos argumentos: nome, A, B, M, S, resultado esperado.
    task automatic check (
        input string      test_name,
        input logic [7:0] a_test,
        input logic [7:0] b_test,
        input logic       m_test,
        input logic [2:0] s_test,
        input logic [7:0] expected_F
    );

        A = a_test;
        B = b_test;
        M = m_test;
        S = s_test;

        #10;    // estabilizacao da saida

        total++;

        if (F === expected_F) begin
            passou++;
            $display("%s[PASSOU]%s %s", VERDE, RESET, test_name);
        end
        else begin
            falhou++;
            $display("%s[FALHOU]%s %s", VERMELHO, RESET, test_name);
            $display("   %s├>%s A = %0d, B = %0d, M = %b, S = %b",
                     VERMELHO, RESET, A, B, M, S);
            $display("   %s├>%s Resultado obtido:   %0d (%h = %b)",
                     VERMELHO, RESET, F, F, F);
            $display("   %s└>%s Resultado esperado: %0d (%h = %b)",
                     VERMELHO, RESET, expected_F, expected_F, expected_F);
        end

    endtask

    initial begin

        // Formas de onda
        $dumpfile("ula.vcd");
        $dumpvars(0, ula_tb);

        $display("========================");
        $display("INICIO DA VERIFICACAO");
        $display("========================");

        // =====================================================
        //  M = 0 : operacoes aritmeticas (A = 12, B = 5)
        // =====================================================
        check("CT01 - A + B",       8'd12, 8'd5, 1'b0, 3'b000, 8'd17);
        check("CT02 - A - B",       8'd12, 8'd5, 1'b0, 3'b001, 8'd7);
        check("CT03 - A * B",       8'd12, 8'd5, 1'b0, 3'b010, 8'd60);
        check("CT04 - A / B",       8'd12, 8'd5, 1'b0, 3'b011, 8'd2);
        check("CT05 - A - 1",       8'd12, 8'd5, 1'b0, 3'b100, 8'd11);
        check("CT06 - B - 1",       8'd12, 8'd5, 1'b0, 3'b101, 8'd4);
        check("CT07 - A + ~B",      8'd12, 8'd5, 1'b0, 3'b110, 8'd6);
        check("CT08 - ~A + B",      8'd12, 8'd5, 1'b0, 3'b111, 8'd248);

        // =====================================================
        //  M = 1 : operacoes logicas (A = 12, B = 5)
        // =====================================================
        check("CT09 - ~A",          8'd12, 8'd5, 1'b1, 3'b000, 8'd243);
        check("CT10 - ~(A | B)",    8'd12, 8'd5, 1'b1, 3'b001, 8'd242);
        check("CT11 - ~(A & B)",    8'd12, 8'd5, 1'b1, 3'b010, 8'd251);
        check("CT12 - ~(A ^ B)",    8'd12, 8'd5, 1'b1, 3'b011, 8'd246);
        check("CT13 - A & B",       8'd12, 8'd5, 1'b1, 3'b100, 8'd4);
        check("CT14 - A | B",       8'd12, 8'd5, 1'b1, 3'b101, 8'd13);
        check("CT15 - A ^ B",       8'd12, 8'd5, 1'b1, 3'b110, 8'd9);
        check("CT16 - ~B",          8'd12, 8'd5, 1'b1, 3'b111, 8'd250);

        // =====================================================
        //  Casos de borda (resultado truncado em 8 bits)
        // =====================================================
        check("CT17.1 - Soma excedendo 8 bits (200 + 100)",
              8'd200, 8'd100, 1'b0, 3'b000, 8'd44);
        check("CT17.2 - Soma maxima (255 + 255)",
              8'd255, 8'd255, 1'b0, 3'b000, 8'd254);

        check("CT18.1 - Subtracao com A < B (0 - 1)",
              8'd0,   8'd1,   1'b0, 3'b001, 8'd255);
        check("CT18.2 - Subtracao com A = B (7 - 7)",
              8'd7,   8'd7,   1'b0, 3'b001, 8'd0);

        check("CT19.1 - Produto excedendo 8 bits (20 * 20)",
              8'd20,  8'd20,  1'b0, 3'b010, 8'd144);
        check("CT19.2 - Produto maximo (255 * 255)",
              8'd255, 8'd255, 1'b0, 3'b010, 8'd1);

        check("CT20.1 - Divisao com A < B (3 / 6)",
              8'd3,   8'd6,   1'b0, 3'b011, 8'd0);
        check("CT20.2 - Divisao com A = B (255 / 255)",
              8'd255, 8'd255, 1'b0, 3'b011, 8'd1);
        check("CT20.3 - Divisao por zero (12 / 0)",
              8'd12,  8'd0,   1'b0, 3'b011, 8'd0);

        check("CT21.1 - A - 1 com A = 0",
              8'd0,   8'd5,   1'b0, 3'b100, 8'd255);
        check("CT21.2 - B - 1 com B = 0",
              8'd12,  8'd0,   1'b0, 3'b101, 8'd255);

        check("CT22 - A + ~B com carry (255 + ~0)",
              8'd255, 8'd0,   1'b0, 3'b110, 8'd254);
        check("CT23 - ~A + B com carry (~0 + 255)",
              8'd0,   8'd255, 1'b0, 3'b111, 8'd254);

        // =====================================================
        //  Relatorio final
        // =====================================================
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