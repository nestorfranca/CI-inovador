`timescale 1ns/1ps


module semaforo_2_tb ();
    reg clk = 1'b0, rst_n, pulso;

    wire rua_1_verde, rua_1_amarelo, rua_1_vermelho;
    wire rua_2_verde, rua_2_amarelo, rua_2_vermelho;


    semaforo_2 dut (.clk(clk), 
                    .rst_n(rst_n), 
                    .pulso(pulso), 
                    .rua_1_verde(rua_1_verde),
                    .rua_1_amarelo(rua_1_amarelo),
                    .rua_1_vermelho(rua_1_vermelho),
                    .rua_2_verde(rua_2_verde),
                    .rua_2_amarelo(rua_2_amarelo),
                    .rua_2_vermelho(rua_2_vermelho));

    always #10 clk = ~clk;

    initial begin
        $dumpfile("Semaforo.vcd"); 
        $dumpvars(0,semaforo_2_tb);
        pulso = 0;
        rst_n = 1;

        #20;

        rst_n = 0;
        

        #20 pulso = 1; 
        #20 pulso = 0; 

        #20 pulso = 1; 
        #20 pulso = 0;

        #20 pulso = 1; 
        #20 pulso = 0;

        #20 pulso = 1; 
        #20 pulso = 0;

        #20 pulso = 1; 
        #20 pulso = 0;

        #20 pulso = 1; 
        #20 pulso = 0; 

      
        $finish();
        
    end

    // always begin
    //    #20;
    //    pulso = 0;
    //    #20;
    //    pulso = 1;

    // end




endmodule