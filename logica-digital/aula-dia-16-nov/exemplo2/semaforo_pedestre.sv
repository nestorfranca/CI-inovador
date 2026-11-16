module semaforo_pedestre (
    input   logic   clk, reset, botao_pedreste,
    output  logic   Q1, Q2, Q3, Q4, Q5
);
    
    typedef enum logic [1:0] { INICIO = 2'd0, VERDE_CARRO = 2'd1, AMARELO_CARRO = 2'd2, VERMELHO_CARRO = 2'd3 } estado;

    estado estado_atual, proximo_estado;

    logic   [2:0]   cont_amarelo = 3'd0, cont_vermelho = 3'd0;

    always_ff @( posedge clk ) begin
        if (reset) begin
            estado_atual <= INICIO; 
        end else begin
            estado_atual <= proximo_estado;
        end    
    end

    always_ff @( posedge clk ) begin : block_contador
        if (reset) begin
            cont_amarelo <= 3'd0;
            cont_vermelho <= 3'd0;
        end else begin
            if (estado_atual == 2'd2) begin
                if (cont_amarelo < 3'd2) begin
                    cont_amarelo <= cont_amarelo+1;
                end else if (cont_amarelo == 3'd2) begin
                    cont_amarelo <= 3'd0;
                end
            end

            if (estado_atual == 2'd3) begin
                if (cont_vermelho < 3'd4) begin
                    cont_vermelho <= cont_vermelho+1;
                end else if (cont_vermelho == 3'd4) begin
                    cont_vermelho <= 3'd0;
                end
            end
        end
    end

    always_comb begin
        proximo_estado = estado_atual;
        case (estado_atual) 
                INICIO: begin
                    proximo_estado = VERDE_CARRO;
                end
                VERDE_CARRO: begin
                    if (botao_pedreste) begin
                        proximo_estado = AMARELO_CARRO;    
                    end
                end
                AMARELO_CARRO: begin
                    if (cont_amarelo == 3'd2) begin
                        proximo_estado = VERMELHO_CARRO;
                    end
                end
                VERMELHO_CARRO: begin
                    if (cont_vermelho == 3'd4) begin
                        proximo_estado = VERDE_CARRO;
                    end
                end
                default : proximo_estado = INICIO;
        endcase
    end

    always_comb begin
        case (estado_atual)
            INICIO: begin
                Q1 = 0;
                Q2 = 0;
                Q3 = 1;
                Q4 = 1;
                Q5 = 0;
            end
            VERDE_CARRO: begin
                Q1 = 0;
                Q2 = 0;
                Q3 = 1;
                Q4 = 1;
                Q5 = 0;
            end
            AMARELO_CARRO: begin
                Q1 = 0;
                Q2 = 1;
                Q3 = 0;
                Q4 = 1;
                Q5 = 0;
            end
            VERMELHO_CARRO: begin
                Q1 = 1;
                Q2 = 0;
                Q3 = 0;
                Q4 = 0;
                Q5 = 1;
            end
            default: begin
                Q1 = 0;
                Q2 = 0;
                Q3 = 1;
                Q4 = 1;
                Q5 = 0;
            end

        endcase
    end

endmodule