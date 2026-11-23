module fsm (
    // Entradas
    input   logic clk,
    input   logic rst,
    input   logic pedestre,

    // Saídas
    output  logic rua_1_vermelho, rua_1_amarelo, rua_1_verde,
    output  logic rua_2_vermelho, rua_2_amarelo, rua_2_verde,
    output  logic pedestre_vermelho, pedestre_verde

);

    typedef enum logic [2:0] {
        R1_verm_R2_verde_ped_verm   = 3'd0,
        R1_verm_R2_amarelo_ped_verm = 3'd1,
        R1_verde_R2_verm_ped_verm   = 3'd2,
        R1_amarelo_R2_verm_ped_verm = 3'd3,
        R1_verm_R2_verm_ped_verde   = 3'd4
    } estado_t;

    estado_t estado_atual, proximo_estado;

    // Guarda a rua anterior que estava em verde
    logic rua_anterior, rua_anterior_prox;

    // pedestre
    logic pedestre_ativo;

    // Registrador de estado
    always_ff @(posedge clk ) begin
        if (rst) begin
            estado_atual <= R1_verm_R2_verde_ped_verm;
            rua_anterior <= 1'b0;
            pedestre_ativo <= 1'b0;
        end
        else begin
            estado_atual <= proximo_estado;
            rua_anterior <= rua_anterior_prox;

                if (pedestre) begin
                    pedestre_ativo <= 1'b1;
                end else if( estado_atual == R1_verm_R2_verm_ped_verde) begin
                    pedestre_ativo <= 1'b0;
                end
        end

    end

    localparam int T_VERDE_R1 = 20;
    localparam int T_VERDE_R2 = 30;
    localparam int T_AMARELO  = 10;  
    localparam int T_PED      = 15;

    logic [4:0] contador;
    logic [4:0] duracao;
    logic       fim_contagem;

    always_comb begin
        case (estado_atual)
            R1_verm_R2_verde_ped_verm:   duracao = T_VERDE_R2;
            R1_verm_R2_amarelo_ped_verm: duracao = T_AMARELO;
            R1_verde_R2_verm_ped_verm:   duracao = T_VERDE_R1;
            R1_amarelo_R2_verm_ped_verm: duracao = T_AMARELO;
            R1_verm_R2_verm_ped_verde:   duracao = T_PED;
            default:                     duracao = T_VERDE_R2;
        endcase
    end

    assign fim_contagem = (contador == duracao - 1);

    always_ff @(posedge clk) begin
        if (rst || fim_contagem) contador <= '0;
        else                     contador <= contador + 1;
    end

    // Lógica de transição
    always_comb begin
        proximo_estado = estado_atual;
        rua_anterior_prox = rua_anterior;

        case (estado_atual)
            R1_verm_R2_verde_ped_verm: begin
                if (fim_contagem) proximo_estado = R1_verm_R2_amarelo_ped_verm;

            end

            R1_verm_R2_amarelo_ped_verm: begin
                if (fim_contagem) begin
                    // pedestre
                    if (pedestre_ativo) begin
                        proximo_estado = R1_verm_R2_verm_ped_verde;
                        rua_anterior_prox = 0;
                    end else begin
                        proximo_estado = R1_verde_R2_verm_ped_verm;
                    end
                end
            end

            R1_verde_R2_verm_ped_verm: begin
                if (fim_contagem) proximo_estado = R1_amarelo_R2_verm_ped_verm;
            
            end

            R1_amarelo_R2_verm_ped_verm: begin
                if (fim_contagem) begin
                    // pedestre
                    if (pedestre_ativo) begin
                        proximo_estado = R1_verm_R2_verm_ped_verde;
                        rua_anterior_prox = 1;
                    end else begin
                        proximo_estado = R1_verm_R2_verde_ped_verm;
                    end
                end
            end

            R1_verm_R2_verm_ped_verde: begin
                if (fim_contagem) proximo_estado = rua_anterior ? R1_verm_R2_verde_ped_verm : R1_verde_R2_verm_ped_verm;  
            end

            default: proximo_estado = R1_verm_R2_verde_ped_verm;
        endcase
    end

    // Lógica de saída
    always_comb begin
        // valores padrão das saídas aqui
        rua_1_vermelho     = 1'b0; 
        rua_1_amarelo      = 1'b0;
        rua_1_verde        = 1'b0;
        rua_2_vermelho     = 1'b0;
        rua_2_amarelo      = 1'b0;
        rua_2_verde        = 1'b0;
        pedestre_vermelho  = 1'b0;
        pedestre_verde     = 1'b0;

        case (estado_atual)
            R1_verm_R2_verde_ped_verm: begin
                rua_1_vermelho = 1'b1;
                rua_2_verde = 1'b1;
                pedestre_vermelho = 1'b1;
            end
            R1_verm_R2_amarelo_ped_verm: begin
                rua_1_vermelho = 1'b1;
                rua_2_amarelo = 1'b1;
                pedestre_vermelho = 1'b1;
            end
            R1_verde_R2_verm_ped_verm: begin
                rua_1_verde = 1'b1;
                rua_2_vermelho = 1'b1;
                pedestre_vermelho = 1'b1;
            end
            R1_amarelo_R2_verm_ped_verm: begin
                rua_1_amarelo = 1'b1;
                rua_2_vermelho = 1'b1;
                pedestre_vermelho = 1'b1;
            end
            R1_verm_R2_verm_ped_verde: begin
                rua_1_vermelho = 1'b1;
                rua_2_vermelho = 1'b1;
                pedestre_verde = 1'b1;
            end
            default: begin
                rua_1_vermelho     = 1'b0; 
                rua_1_amarelo      = 1'b0;
                rua_1_verde        = 1'b0;
                rua_2_vermelho     = 1'b0;
                rua_2_amarelo      = 1'b0;
                rua_2_verde        = 1'b0;
                pedestre_vermelho  = 1'b0;
                pedestre_verde     = 1'b0;
            end
        endcase
    end

endmodule