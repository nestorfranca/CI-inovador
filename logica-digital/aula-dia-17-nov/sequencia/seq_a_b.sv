module moduleName (
    input   logic   clk, reset,
    input   logic   a, b,
    output  logic   seq_a, seq_b
);

    typedef enum logic [2:0] { INICIO = 3'd0, A1 = 3'd1, A2 = 3'd2, A3 = 3'd3, B1 = 3'd4, B2 = 3'd5, B3 = 3'd6 } estado;

    // testa se os as entradas são unicas
    logic so_a, so_b;
    assign so_a = a & ~b;
    assign so_b = b & ~a;

    estado estado_atual;
    estado prox_estado;

    always_ff @( posedge clk ) begin : block_proximo_estado
        if (reset) estado_atual <= INICIO;
        else estado_atual <= prox_estado;
    end

    always_comb begin : block_estados
        prox_estado = estado_atual;
        seq_a = 1'b0;
        seq_b = 1'b0;

        case (estado_atual)
            INICIO: begin
                    if (so_a) prox_estado = A1;
                    else if (so_b) prox_estado = B1;
            end
            A1: begin
                if (so_a) prox_estado = A2;
                else if (so_b) prox_estado = B1;
            end
            A2: begin
                if (so_a) prox_estado = A3;
                else if (so_b) prox_estado = B1;
            end
            A3: begin
                seq_a = 1'b1;

                if (so_a) prox_estado = A1;
                else if (so_b) prox_estado = B1;
            end
            B1: begin
                if (so_b) prox_estado = B2;
                else if (so_a) prox_estado = A1;
            end
            B2: begin
                if (so_b) prox_estado = B3;
                else if (so_a) prox_estado = A1;
            end
            B3: begin
                seq_b = 1'b1;

                if (so_b) prox_estado = B1;
                else if (so_a) prox_estado = A1;
            end
            default : prox_estado = INICIO;
        endcase
    end

    // assign seq_a = (estado_atual == A3) ? 1:0;
    // assign seq_b = (estado_atual == B3) ? 1:0;

endmodule