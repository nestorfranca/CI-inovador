`timescale 1ns/1ps

module tb ();

    reg clk = 0;
    reg reset;
    reg botao_pedestre;

    wire Q1, Q2, Q3, Q4, Q5;

    semaforo_pedestre dut (
        .clk(clk), .reset(reset), .botao_pedestre(botao_pedestre),
        .Q1(Q1), .Q2(Q2), .Q3(Q3), .Q4(Q4), .Q5(Q5)
    );

    // initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("semaforo.vcd");
        $dumpvars(0, tb);

        reset = 1;              // reset ativo desde o início
        botao_pedestre = 0;

        #22 reset = 0;          // solta o reset (fora da borda do clock)

        #30 botao_pedestre = 1; // aperta o botão
        #10 botao_pedestre = 0; // solta (pulso de 1 ciclo)

        #200                    // tempo para amarelo + vermelho + volta ao verde
        $finish();
    end

endmodule