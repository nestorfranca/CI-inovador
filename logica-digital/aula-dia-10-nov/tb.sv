`timescale 1ns/1ps

module tb ();
    reg clk;
    reg reset;
    reg [4:0] valor_maximo;
    wire fim
    wire [4:0] contagem;

    contador inst_contador(.clk(clk), .reset(reset), .valor_maximo(valor_maximo), .fim(fim), .contagem(contagem));

    initial begin
        clk = 0;
    end

    initial begin
        reset = 1;
        #35;
        reset = 0;
    end

    always begin
        clk = !clk;
        #5ns;
    end

    

endmodule