`timescale 1ns/1ps

module tb ();

    reg clk = 0;
    reg rst;
    reg pedestre;

    wire rua_1_vermelho, rua_1_amarelo, rua_1_verde;
    wire rua_2_vermelho, rua_2_amarelo, rua_2_verde;
    wire pedestre_vermelho, pedestre_verde;

    fsm dut (
        .clk(clk), .rst(rst), .pedestre(pedestre),
        .rua_1_vermelho(rua_1_vermelho), .rua_1_amarelo(rua_1_amarelo), .rua_1_verde(rua_1_verde),
        .rua_2_vermelho(rua_2_vermelho), .rua_2_amarelo(rua_2_amarelo), .rua_2_verde(rua_2_verde),
        .pedestre_vermelho(pedestre_vermelho), .pedestre_verde(pedestre_verde)
    );

    // 1 ciclo de clock = 10 ns (representa 1 s no hardware real)
    always #5 clk = ~clk;
    initial begin
        $sdf_annotate("atrasos_meu_design.sdf",tb.dut,, "sdf-annotation.log","MAXIMUM"); 
    end

    initial begin

        $dumpfile("fsm.vcd");
        $dumpvars(0, tb);

        rst = 1;                  // reset ativo desde o início
        pedestre = 0;

        #22 rst = 0;              // solta o reset (fora da borda do clock)

        // Pedido 1: durante o verde da rua 2 (deve ser memorizado
        // e atendido só depois do amarelo da rua 2)
        #80 pedestre = 1;
        #10 pedestre = 0;         // pulso de 1 ciclo

        // Espera o pedestre ser atendido e a rua 1 abrir
        #500;

        // Pedido 2: durante o verde da rua 1 (atendido depois do amarelo da rua 1)
        pedestre = 1;
        #10 pedestre = 0;

        // Tempo para completar o ciclo e voltar ao verde da rua 2
        #700 $finish();
    end

endmodule