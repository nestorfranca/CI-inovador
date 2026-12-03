
`timescale 1ns/1ps

module counter_tb ();

    logic       clk  = 0;
    logic       rstn = 0;
    logic [3:0] out;

    counter dut (.clk(clk), .rstn(rstn), .out(out));

    always #5 clk = ~clk;

    // Classe de estimulos aleatorios
    class Estimulo;
        rand bit rstn;

        constraint restricoes {
            rstn dist {0 := 10, 1 := 90};
        }
    endclass

    // Variaveis de controle
    logic [3:0] out_esperado;
    logic [3:0] out_anterior;

    int count_rst   = 0;
    int count_trans = 0;
    int count_estados = 0;

    int test_exe  = 0;
    int test_pass = 0;
    int test_fail = 0;

    // Estados distintos
    logic [15:0] estados = 16'b0;

    // Declaracao do objeto
    Estimulo estimulo;

    initial begin
        estimulo = new();

        // Inicializacao do modelo de referencia
        out_esperado = 4'd0;

        // Aplicacao do reset inicial
        rstn = 0;
        @(posedge clk);
        #1;

        // Geracao de 1000 estimulos aleatorios
        repeat (1000) begin

            // Aplicacao do estimulo na borda de descida
            @(negedge clk);

            if (!estimulo.randomize())
                $fatal(1, "Falha na randomizacao!");

            rstn = estimulo.rstn;

            // Armazena o valor anterior
            out_anterior = out_esperado;

            // Modelo de referencia
            if (!rstn) begin
                out_esperado = 4'd0;
                count_rst = count_rst + 1;
            end else begin
                out_esperado = out_esperado + 4'd1;
            end

            // Contabiliza transicoes de 15 para 0
            if (rstn && out_anterior == 4'd15)
                count_trans = count_trans + 1;

            // Aguarda a atualizacao do DUT
            @(posedge clk);
            #1;

            estados[out] = 1'b1;

            test_exe = test_exe + 1;

            // Comparacao automatica
            if (out === out_esperado) begin
                test_pass = test_pass + 1;
            end
            else begin
                test_fail = test_fail + 1;
                $display("ERRO: esperado=%0d, obtido=%0d",
                         out_esperado, out);
            end
        end

        
        foreach (estados[i]) begin
            if (estados[i]) begin
                count_estados = count_estados + 1;
            end
        end
        

        // Relatorio final
        $display("\n======= RELATORIO FINAL =======");
        $display("Testes executados:  %0d", test_exe);
        $display("Acertos:            %0d", test_pass);
        $display("Erros:              %0d", test_fail);
        $display("Resets:             %0d", count_rst);
        $display("Estados execitados: %0d", count_estados);
        $display("Transicoes 15->0:   %0d", count_trans);
        $display("===============================");

        $finish;
    end

endmodule
