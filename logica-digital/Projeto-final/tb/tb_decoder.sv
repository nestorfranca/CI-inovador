`timescale 1ns/1ps

// Loopback: saida do codificador ligada na entrada do decodificador
module tb;
    reg         clk     = 0;
    reg         reset   = 1;
    reg  [15:0] bits    = 16'h0000;
    reg         sync_t  = 0;
    reg         gatilho = 0;
    logic        clk_1M;

    wire        TX, TX_n, sync_cod;
    wire        dado_valido, sync_dec, paridade_ok;
    wire [15:0] dado;

    integer erros  = 0;
    integer pulsos = 0;      // quantos ciclos de dado_valido na palavra atual
    reg     valido_ant = 0;

    codificador_manchester cod (
        .clk(clk), .reset(reset), .bits(bits), .sync_t(sync_t), .gatilho(gatilho),
        .TX(TX), .TX_n(TX_n), .sync(sync_cod)
    );

    decodificador_manchester dec (
        .clk(clk), .reset(reset), .RX(TX), .RX_n(TX_n),
        .dado_valido(dado_valido), .dado(dado), .sync(sync_dec), .paridade_ok(paridade_ok)
    );

    always_ff @(posedge clk)
        clk_1M <= ~cod.count[3];

    // clock de 16 MHz (periodo 62,5 ns)
    always #31.25 clk = ~clk;

    // Verificacoes continuas
    always @(posedge clk) begin
        if (TX && TX_n) begin
            $display("ERRO: TX e TX_n altos juntos em %t", $time);
            erros = erros + 1;
        end
        if (dado_valido && valido_ant) begin
            $display("ERRO: dado_valido durou mais de 1 ciclo em %t", $time);
            erros = erros + 1;
        end
        if (dado_valido && !valido_ant) pulsos = pulsos + 1;
        valido_ant <= dado_valido;
    end

    // Envia uma palavra e confere o que o decodificador recebeu
    task envia;
        input [15:0] palavra;
        input        tipo;
        integer      ciclos;
        begin
            pulsos = 0;
            @(negedge clk);
            bits = palavra; sync_t = tipo; gatilho = 1;
            @(negedge clk);
            gatilho = 0;

            ciclos = 0;
            while (dado_valido !== 1'b1 && ciclos < 600) begin
                @(negedge clk);
                ciclos = ciclos + 1;
            end

            if (dado_valido !== 1'b1) begin
                $display("ERRO: timeout esperando dado_valido (palavra %h)", palavra);
                erros = erros + 1;
            end else begin
                $display("%t palavra=%h tipo=%b -> dado=%h sync=%b paridade_ok=%b (%0d ciclos)",
                         $time, palavra, tipo, dado, sync_dec, paridade_ok, ciclos);
                if (dado        !== palavra) begin $display("ERRO: dado errado");        erros = erros + 1; end
                if (sync_dec    !== tipo)    begin $display("ERRO: sync errado");        erros = erros + 1; end
                if (paridade_ok !== 1'b1)    begin $display("ERRO: paridade_ok != 1");   erros = erros + 1; end
            end

            repeat (10) @(negedge clk);   // folga ate a proxima palavra
            if (pulsos != 1) begin
                $display("ERRO: %0d pulsos de dado_valido, esperado 1", pulsos);
                erros = erros + 1;
            end
        end
    endtask

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars(0, tb);

        repeat (4) @(negedge clk);
        reset = 0;
        repeat (2) @(negedge clk);

        envia(16'hA5C3, 1);   // sync de comando/status
        envia(16'hA5C3, 0);   // sync de dado
        envia(16'h0000, 1);
        envia(16'hFFFF, 0);
        envia(16'h1234, 1);

        if (erros == 0) $display("PASSOU: nenhum erro");
        else            $display("FALHOU: %0d erro(s)", erros);
        $finish;
    end

    // Seguranca: encerra se algo travar
    initial begin
        #1000000;
        $display("ERRO: timeout geral");
        $finish;
    end
endmodule