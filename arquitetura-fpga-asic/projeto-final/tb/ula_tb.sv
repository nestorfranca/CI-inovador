`timescale 1ns/1ps

module ula_tb;

    // Sinais conectados à ULA.
    logic [7:0] A, B;
    logic       M;
    logic [2:0] S;

    wire [7:0] F;

    // Contadores da verificação.
    int total  = 0;
    int passed = 0;
    int failed = 0;

    // DUT: circuito que será testado.
    ula dut (
        .A(A),
        .B(B),
        .M(M),
        .S(S),
        .F(F)
    );

    // Aplica as entradas e compara a saída com o valor esperado.
    task automatic check (
        input string      test_name,
        input logic [7:0] a_test,
        input logic [7:0] b_test,
        input logic       m_test,
        input logic [2:0] s_test,
        input logic [7:0] expected_result
    );

        A = a_test;
        B = b_test;
        M = m_test;
        S = s_test;

        #10;

        total++;

        if (F === expected_result) begin
            passed++;
            $display("[PASS] %s", test_name);
        end
        else begin
            failed++;

            $display("[FAIL] %s", test_name);
            $display("A=%0d B=%0d M=%b S=%b", A, B, M, S);
            $display("F obtido=%0d | esperado=%0d",
                     F, expected_result);
        end

    endtask

    initial begin
        // Arquivo para visualizar as formas de onda.
        $dumpfile("ula8.vcd");
        $dumpvars(0, ula_tb);

        $display("INICIO DA VERIFICACAO");

        // Ordem dos argumentos:
        // nome, A, B, M, S, resultado esperado.

        // Operações lógicas: M = 1.
        check("CT01 - NOT A",
              8'd12, 8'd5, 1'b1, 3'b000, 8'd243);

        check("CT02 - NOR",
              8'd12, 8'd5, 1'b1, 3'b001, 8'd242);

        check("CT03 - NAND",
              8'd12, 8'd5, 1'b1, 3'b010, 8'd251);

        check("CT04 - XNOR",
              8'd12, 8'd5, 1'b1, 3'b011, 8'd246);

        check("CT05 - AND",
              8'd12, 8'd5, 1'b1, 3'b100, 8'd4);

        check("CT06 - OR",
              8'd12, 8'd5, 1'b1, 3'b101, 8'd13);

        check("CT07 - XOR",
              8'd12, 8'd5, 1'b1, 3'b110, 8'd9);

        check("CT08 - NOT B",
              8'd12, 8'd5, 1'b1, 3'b111, 8'd250);

        // Operações aritméticas: M = 0.
        check("CT09 - A + B",
              8'd12, 8'd5, 1'b0, 3'b000, 8'd17);

        check("CT10 - A - B",
              8'd12, 8'd5, 1'b0, 3'b001, 8'd7);

        check("CT11 - A * B",
              8'd12, 8'd5, 1'b0, 3'b010, 8'd60);

        check("CT12 - Divisao inteira",
              8'd12, 8'd5, 1'b0, 3'b011, 8'd2);

        check("CT13 - A - 1",
              8'd12, 8'd5, 1'b0, 3'b100, 8'd11);

        check("CT14 - B - 1",
              8'd12, 8'd5, 1'b0, 3'b101, 8'd4);

        check("CT15 - A + NOT B",
              8'd12, 8'd5, 1'b0, 3'b110, 8'd6);

        check("CT16 - NOT A + B",
              8'd12, 8'd5, 1'b0, 3'b111, 8'd248);

        // Casos adicionais.
        check("CT17 - Soma excedendo 8 bits",
              8'd200, 8'd100, 1'b0, 3'b000, 8'd44);

        check("CT18 - Produto excedendo 8 bits",
              8'd20, 8'd20, 1'b0, 3'b010, 8'd144);

        check("CT19 - Subtracao com A menor que B",
              8'd0, 8'd1, 1'b0, 3'b001, 8'd255);

        check("CT20 - Divisao por zero",
              8'd12, 8'd0, 1'b0, 3'b011, 8'd0);

        check("CT21 - Decremento de A igual a zero",
              8'd0, 8'd5, 1'b0, 3'b100, 8'd255);

        check("CT22 - Decremento de B igual a zero",
              8'd12, 8'd0, 1'b0, 3'b101, 8'd255);

        // Relatório final.
        $display("--------------------------------");
        $display("Total de testes  : %0d", total);
        $display("Testes aprovados : %0d", passed);
        $display("Testes reprovados: %0d", failed);
        $display("--------------------------------");

        if (failed == 0)
            $display("VERIFICACAO APROVADA");
        else
            $fatal(1, "VERIFICACAO REPROVADA");

        $finish;
    end

endmodule