`timescale 1ns/1ps


module tb_dec_i2c;

    logic       clk = 0;
    logic       reset;
    logic       sda = 1;
    logic       scl = 1;
    logic       pronto;
    logic [6:0] endereco_local = 7'b1100100;

    logic [6:0] endereco_recebido;
    logic       operacao, escrita, stop;

    dec_i2c dut (.*);

    // clock de 10 ns
    always #5 clk = ~clk;

    // contadores de pulsos
    int escrita_cnt = 0;
    int stop_cnt    = 0;
    int erros       = 0;

    always @(posedge clk) begin
        if (escrita) escrita_cnt++;
        if (stop)    stop_cnt++;
    end

    // ------------------------------------------------------------
    // Tarefas que geram a forma de onda I2C (SCL ~ 200 ns de periodo)
    // ------------------------------------------------------------
    task automatic i2c_start();
        sda = 1; scl = 1; #100;
        sda = 0;          #100;   // Start: SDA cai com SCL alto
        scl = 0;          #50;
    endtask

    task automatic i2c_bit(input logic b);
        sda = b;  #50;            // SDA muda com SCL baixo
        scl = 1;  #100;           // borda de subida: dado amostrado
        scl = 0;  #50;
    endtask

    task automatic i2c_stop();
        sda = 0; scl = 0; #50;
        scl = 1;          #100;
        sda = 1;          #100;   // Stop: SDA sobe com SCL alto
    endtask

    // transacao: Start + 7 bits de endereco + operacao + ACK + Stop
    task automatic transacao(input logic [6:0] addr, input logic op,
                             input int esc_esperado, input string nome);
        int esc_ini, stp_ini;
        esc_ini = escrita_cnt;
        stp_ini = stop_cnt;

        i2c_start();
        for (int i = 6; i >= 0; i--) i2c_bit(addr[i]);
        i2c_bit(op);          // bit de operacao
        i2c_bit(1'b0);        // ACK do escravo
        i2c_stop();
        #100;

        if (endereco_recebido !== addr) begin
            $display("[ERRO] %s: endereco_recebido=%b esperado=%b", nome, endereco_recebido, addr);
            erros++;
        end
        if (operacao !== op) begin
            $display("[ERRO] %s: operacao=%b esperado=%b", nome, operacao, op);
            erros++;
        end
        if ((escrita_cnt - esc_ini) != esc_esperado) begin
            $display("[ERRO] %s: pulsos de escrita=%0d esperado=%0d", nome, escrita_cnt - esc_ini, esc_esperado);
            erros++;
        end
        if ((stop_cnt - stp_ini) != 1) begin
            $display("[ERRO] %s: pulsos de stop=%0d esperado=1", nome, stop_cnt - stp_ini);
            erros++;
        end
        $display("[OK?] %s: addr=%b op=%b escritas=%0d", nome, endereco_recebido, operacao,
                 escrita_cnt - esc_ini);
    endtask

    initial begin
        $dumpfile("tb_dec_i2c.vcd");
        $dumpvars(0, tb_dec_i2c);

        reset  = 1;
        pronto = 1;
        #50 reset = 0;
        #100;

        // 1) endereco local + escrita (op = 0)  -> escrita deve pulsar
        transacao(7'b1100100, 1'b0, 1, "escrita no endereco local");

        // 2) endereco local + leitura (op = 1)  -> sem pulso
        transacao(7'b1100100, 1'b1, 0, "leitura no endereco local");

        // 3) outro endereco + escrita           -> sem pulso
        transacao(7'b1010101, 1'b0, 0, "escrita em outro endereco");

        // 4) novamente local + escrita
        transacao(7'b1100100, 1'b0, 1, "escrita no endereco local (2)");

        // 5) com pronto = 0 o Start deve ser ignorado
        pronto = 0;
        begin
            int esc_ini;
            esc_ini = escrita_cnt;   // atribuicao separada (evita init estatico no tempo 0)
            i2c_start();
            for (int i = 6; i >= 0; i--) i2c_bit(endereco_local[i]);
            i2c_bit(1'b0);
            i2c_bit(1'b0);
            i2c_stop();
            #100;
            if (escrita_cnt != esc_ini) begin
                $display("[ERRO] pronto=0: escrita nao deveria pulsar");
                erros++;
            end else $display("[OK] pronto=0 ignorou a transacao");
        end
        pronto = 1;

        #200;
        if (erros == 0) $display("=== TESTE CONCLUIDO SEM ERROS ===");
        else            $display("=== TESTE CONCLUIDO COM %0d ERRO(S) ===", erros);
        $finish;
    end

endmodule
