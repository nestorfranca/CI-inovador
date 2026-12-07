`timescale 1ns/1ps

module ula_tb;

    logic [7:0] A, B;
    logic       M;
    logic [2:0] S;
    logic [7:0] F;

    int total = 0;
    int erros = 0;

    ula dut (.A(A), .B(B), .M(M), .S(S), .F(F));

    // Aplica as entradas e compara a saida com o valor esperado.
    task automatic check (
        input string      nome,
        input logic [7:0] a,
        input logic [7:0] b,
        input logic       m,
        input logic [2:0] s,
        input logic [7:0] esperado
    );
        A = a;  B = b;  M = m;  S = s;
        #10;
        total++;
        if (F === esperado)
            $display("[PASSOU] %s", nome);
        else begin
            erros++;
            $display("[FALHOU] %s | A=%0d B=%0d M=%b S=%b | obtido=%0d esperado=%0d",
                     nome, A, B, M, S, F, esperado);
        end
    endtask

    initial begin
        $display("INICIO DA VERIFICACAO");

        // M = 0: aritmeticas (A = 12, B = 5)
        check("A + B",    12, 5, 0, 3'b000, 17);
        check("A - B",    12, 5, 0, 3'b001, 7);
        check("A * B",    12, 5, 0, 3'b010, 60);
        check("A / B",    12, 5, 0, 3'b011, 2);
        check("A - 1",    12, 5, 0, 3'b100, 11);
        check("B - 1",    12, 5, 0, 3'b101, 4);
        check("A + ~B",   12, 5, 0, 3'b110, 6);
        check("~A + B",   12, 5, 0, 3'b111, 248);

        // M = 1: logicas (A = 12, B = 5)
        check("~A",       12, 5, 1, 3'b000, 243);
        check("~(A | B)", 12, 5, 1, 3'b001, 242);
        check("~(A & B)", 12, 5, 1, 3'b010, 251);
        check("~(A ^ B)", 12, 5, 1, 3'b011, 246);
        check("A & B",    12, 5, 1, 3'b100, 4);
        check("A | B",    12, 5, 1, 3'b101, 13);
        check("A ^ B",    12, 5, 1, 3'b110, 9);
        check("~B",       12, 5, 1, 3'b111, 250);

        // Casos de borda
        check("Soma truncada em 8 bits (200 + 100)", 200, 100, 0, 3'b000, 44);
        check("Divisao por zero (12 / 0)",            12,   0, 0, 3'b011, 0);

        $display("--------------------------------");
        $display("Total de testes : %0d", total);
        $display("Testes aprovados: %0d", total - erros);
        $display("Testes reprovados: %0d", erros);
        $display("--------------------------------");

        if (erros == 0)
            $display("VERIFICACAO APROVADA");
        else
            $fatal(1, "VERIFICACAO REPROVADA");

        $finish;
    end

endmodule