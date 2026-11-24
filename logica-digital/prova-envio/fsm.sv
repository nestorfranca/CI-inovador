module fsm (
    input  logic clk,
    input  logic rst_n
    // adicione suas entradas e saídas aqui
);

    typedef enum logic [2:0] {
        ESTADO_0,
        ESTADO_1,
        ESTADO_2,
        ESTADO_3,
        ESTADO_4
    } estado_t;

    estado_t estado_atual, proximo_estado;

    // Registrador de estado
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            estado_atual <= ESTADO_0;
        else
            estado_atual <= proximo_estado;
    end

    // Lógica de transição
    always_comb begin
        proximo_estado = estado_atual;

        case (estado_atual)
            ESTADO_0: begin
                // sua lógica aqui
            end

            ESTADO_1: begin
                // sua lógica aqui
            end

            ESTADO_2: begin
                // sua lógica aqui
            end

            ESTADO_3: begin
                // sua lógica aqui
            end

            ESTADO_4: begin
                // sua lógica aqui
            end

            default: proximo_estado = ESTADO_0;
        endcase
    end

    // Lógica de saída
    always_comb begin
        // valores padrão das saídas aqui

        case (estado_atual)
            ESTADO_0: ;
            ESTADO_1: ;
            ESTADO_2: ;
            ESTADO_3: ;
            ESTADO_4: ;
            default: ;
        endcase
    end

endmodule