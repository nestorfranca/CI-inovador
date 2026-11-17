`timescale 1ns/1ps

module tb_moduleName;
    logic clk = 0, reset = 1, a = 0, b = 0;
    logic seq_a, seq_b;
    int   erros = 0, pulsos_a = 0, pulsos_b = 0;
    int   ca, cb;

    moduleName dut (.*);

    always #5 clk = ~clk;

    // Modelo de referência: ciclo sem pulso mantém a contagem
    always_ff @(posedge clk)
        if (reset | (a & b)) begin ca <= 0; cb <= 0; end
        else if (a)          begin ca <= (ca == 3) ? 1 : ca + 1; cb <= 0; end
        else if (b)          begin cb <= (cb == 3) ? 1 : cb + 1; ca <= 0; end
        else begin
            if (ca == 3) ca <= 0;    // saída dura 1 ciclo
            if (cb == 3) cb <= 0;
        end

    // Checker
    always @(negedge clk) begin
        if (seq_a !== (ca == 3) || seq_b !== (cb == 3)) begin
            erros++;
            $display("[%0t] ERRO: seq_a=%b seq_b=%b (esp %b %b)", $time, seq_a, seq_b, ca == 3, cb == 3);
        end
        if (seq_a === 1'b1) begin pulsos_a++; $display("[%0t] seq_a", $time); end
        if (seq_b === 1'b1) begin pulsos_b++; $display("[%0t] seq_b", $time); end
    end

    // run: cada caractere é um ciclo (a, b ou 0 = nenhum). idle: n ciclos sem pulso.
    task automatic run(string s);
        for (int i = 0; i < s.len(); i++) begin
            @(negedge clk);
            a = (s[i] == "a");
            b = (s[i] == "b");
        end
    endtask

    task automatic idle(int n);
        repeat (n) begin @(negedge clk); a = 0; b = 0; end
    endtask

    initial begin
        $dumpfile("tb_moduleName.vcd");
        $dumpvars(0, tb_moduleName);

        repeat (2) @(negedge clk);
        reset = 0;
        idle(5);

        // ---------- trecho de cima da imagem ----------
        run("a0b"); idle(18);   // a (quebrada pelo b); b#1
        run("b");   idle(5);    // b#2
        run("b");   idle(16);   // b#3  -> seq_b
        run("a0a"); idle(17);   // a#1, a#2
        run("a");   idle(2);    // a#3  -> seq_a
        run("b");   idle(3);    // b#1
        run("a");   idle(4);    // a quebra b (X)
        run("b");   idle(4);    // b quebra a; b#1
        run("b");   idle(3);    // b#2
        run("a");               // a quebra b (X)

        // ---------- trecho de baixo da imagem ----------
        run("b");   idle(12);   // b#1
        run("b");   idle(2);    // b#2
        run("a0b"); idle(11);   // a quebra b (X); b#1
        run("b");   idle(13);   // b#2
        run("a");   idle(6);    // a quebra b (X); a#1
        run("a0b"); idle(5);    // a#2; b quebra a; b#1
        run("b");   idle(5);    // b#2
        run("b");   idle(10);   // b#3  -> seq_b

        $display("seq_a: %0d pulso(s) (esp 1) | seq_b: %0d pulso(s) (esp 2)", pulsos_a, pulsos_b);
        if (erros == 0 && pulsos_a == 1 && pulsos_b == 2) $display("PASSOU");
        else                                              $display("FALHOU: %0d erro(s)", erros);
        $finish;
    end
endmodule
