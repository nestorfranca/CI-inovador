module contador ();
    input clk;
    input reset;
    input [4:0] valor_maximo;
    output reg fim;
    output reg [4:0] contagem;
    
    reg [4:0] prox_contagem;

    // Sequencial - registrador
    always @(posedge clk) begin
        contagem <= prox_contagem;
    end

    // combinacional - lógica comb.
    always_comb begin
        prox_contagem = contagem + 1;
        fim = 0;

        if (reset) begin
            prox_contagem = 0;
        end else if (contagem == valor_maximo) begin
            prox_contagem = 0;
            fim = 1;
        end
    end

endmodule