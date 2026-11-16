module seq (
    input  logic clk, reset, x,
    output logic match
);

    localparam logic [3:0] SEQUENCIA = 4'b0111;

    logic [3:0] sequencia_atual, proxima_sequencia;

    // Lógica combinacional: calcula o próximo valor do deslocamento
    always_comb begin
        proxima_sequencia = {sequencia_atual[2:0], x};
    end

    // Lógica sequencial: registra o estado
    always_ff @(posedge clk) begin
        if (reset)
            sequencia_atual <= 4'b0000;
        else
            sequencia_atual <= proxima_sequencia;
    end

    // Saída
    assign match = (sequencia_atual == SEQUENCIA);

endmodule