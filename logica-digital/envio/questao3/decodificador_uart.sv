module decodificador_uart (
    input  logic       clk,
    input  logic       reset,     
    input  logic       RX,        
    output logic       dado_valido,         
    output logic [7:0] dado,     
    output logic       paridade,  
    output logic       inicio
);

    typedef enum logic [2:0] { 
        AGUARDA     = 3'b000,
        REC_DADO    = 3'b010,
        PARIDADE    = 3'b011,
        STOP        = 3'b100
    } state_t;

    state_t estado_atual, proximo_estado;

    logic [7:0] dado_recebido_atual, proximo_dado_recebido;
    logic [2:0] count_atual, proximo_count;
    logic       paridade_atual, proximo_paridade;
    logic       dv_atual, proximo_dv;

    // Bloco Sequencial: atualiza os estados de todos os registrados (estado da FSM e dos dado armazenados)
    always_ff @( posedge clk or posedge reset) 
    begin: atualiza_estado
        if (reset) begin
            estado_atual        <= AGUARDA;
            dado_recebido_atual <= 8'd0;
            count_atual         <= 3'd0;
            paridade_atual      <= 1'd0;
            dv_atual            <= 1'd0;
        end
        else begin
            estado_atual        <= proximo_estado;
            dado_recebido_atual <= proximo_dado_recebido;
            count_atual         <= proximo_count;
            paridade_atual      <= proximo_paridade;
            dv_atual            <= proximo_dv;
        end
    end

    always_comb 
    begin: transicao_de_estados 
        // default:
        proximo_estado        = estado_atual;
        proximo_dado_recebido = dado_recebido_atual;
        proximo_count         = count_atual;
        proximo_paridade      = 1'b1;   
        proximo_dv            = 1'b0;  
        inicio                = 1'b0;

        case(estado_atual)
            AGUARDA: begin
                proximo_count = 3'd0;   

                
                if (RX == 1'b0) begin
                    inicio = 1'b1;
                    proximo_paridade = 1'b1;    
                    proximo_estado = REC_DADO;
                end
            end

            REC_DADO: begin
                proximo_dado_recebido[count_atual] = RX;   

                proximo_count = count_atual + 3'd1; 
                if (count_atual == 3'd7) begin
                    proximo_estado = PARIDADE;
                end
            end

            PARIDADE: begin
                proximo_paridade = (RX == (^dado_recebido_atual));
                proximo_estado  = STOP;
            end

            STOP: begin
                if (RX == 1'b1) begin
                    proximo_dv = 1'b1;
                end
                proximo_estado = AGUARDA;
            end

            default: begin
                proximo_estado = AGUARDA;
            end
        endcase
    end

    assign dado     = dado_recebido_atual;
    assign paridade = paridade_atual;
    assign dado_valido       = dv_atual;
endmodule