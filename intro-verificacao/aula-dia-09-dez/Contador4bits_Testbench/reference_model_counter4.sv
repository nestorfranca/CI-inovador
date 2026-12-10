module reference_model (
    input logic clk,
    input logic rstn,
    output logic [3:0] out_esperado
);

    int contagem;

    always @(posedge clk) begin

        if (!rstn)
            contagem = 0;
        else
            contagem = (contagem + 1) % 16;

        out_esperado = contagem[3:0];

    end

endmodule