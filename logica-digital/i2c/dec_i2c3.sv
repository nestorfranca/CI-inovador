// -----------------------------------------------------------------------------
// dec_i2c : decodificador de endereco/operacao I2C (sintetizavel)
// FSM em 3 blocos: registrador de estado / logica de transicao / logica de saida
// -----------------------------------------------------------------------------
module dec_i2c (
    input  logic       clk,              // clock do sistema (10 ns)
    input  logic       reset,            // reset ativo alto
    input  logic       sda,              // sinal SDA do I2C
    input  logic       scl,              // sinal SCL do I2C
    input  logic       pronto,           // pode iniciar nova transacao
    input  logic [6:0] endereco_local,   // endereco usado na comparacao

    output logic [6:0] endereco_recebido, // addr_ff
    output logic       operacao,          // 8o bit apos o Start
    output logic       escrita,           // end. igual ao local e operacao = 0
    output logic       stop               // pulso de 1 ciclo na condicao Stop
);

    // ------------------------------------------------------------------
    // Valor anterior de SDA e SCL
    // ------------------------------------------------------------------
    logic sda_d, scl_d;

    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            sda_d <= 1'b1;
            scl_d <= 1'b1;
        end else begin
            sda_d <= sda;
            scl_d <= scl;
        end
    end

    // ------------------------------------------------------------------
    // 2.2 Deteccao combinacional de Start, Stop e borda de subida de SCL
    // ------------------------------------------------------------------
    logic start_cond, stop_cond, sobe_scl;

    always_comb begin
        start_cond = scl &  sda_d & ~sda;   // SDA cai com SCL alto
        stop_cond  = scl & ~sda_d &  sda;   // SDA sobe com SCL alto
        sobe_scl   = scl & ~scl_d;          // borda de subida de SCL
    end

    // ------------------------------------------------------------------
    // Maquina de estados
    // ------------------------------------------------------------------
    typedef enum logic [2:0] {
        IDLE,        // aguarda Start (com pronto = 1)
        ADDR,        // captura os 7 bits de endereco (MSB primeiro)
        OPER,        // captura o 8o bit (operacao)
        CHECA,       // 1 ciclo: compara endereco e gera pulso de escrita
        WAIT_STOP    // ACK/dados ignorados; aguarda Stop
    } estado_t;

    estado_t estado_atual, proximo_estado;

    logic [2:0] cnt;        // bits de endereco ja recebidos
    logic [6:0] addr_ff;

    assign endereco_recebido = addr_ff;

    // Registrador de estado
    always_ff @(posedge clk or posedge reset) begin
        if (reset)
            estado_atual <= IDLE;
        else
            estado_atual <= proximo_estado;
    end

    // Logica de transicao
    always_comb begin
        proximo_estado = estado_atual;

        case (estado_atual)
            IDLE: begin
                if (start_cond && pronto)
                    proximo_estado = ADDR;
            end

            ADDR: begin
                if (start_cond)
                    proximo_estado = ADDR;              // repeated start
                else if (stop_cond)
                    proximo_estado = IDLE;
                else if (sobe_scl && cnt == 3'd6)
                    proximo_estado = OPER;              // 7o bit capturado
            end

            OPER: begin
                if (start_cond)
                    proximo_estado = ADDR;
                else if (stop_cond)
                    proximo_estado = IDLE;
                else if (sobe_scl)
                    proximo_estado = CHECA;             // 8o bit capturado
            end

            CHECA: begin
                if (start_cond)
                    proximo_estado = ADDR;
                else if (stop_cond)
                    proximo_estado = IDLE;
                else
                    proximo_estado = WAIT_STOP;
            end

            WAIT_STOP: begin
                if (start_cond)
                    proximo_estado = ADDR;
                else if (stop_cond)
                    proximo_estado = IDLE;
            end

            default: proximo_estado = IDLE;
        endcase
    end

    // Logica de saida (escrita = pulso de 1 ciclo, pois CHECA dura 1 ciclo)
    always_comb begin
        escrita = 1'b0;

        case (estado_atual)
            IDLE:      ;
            ADDR:      ;
            OPER:      ;
            CHECA:     escrita = (addr_ff == endereco_local) && !operacao;
            WAIT_STOP: ;
            default:   ;
        endcase
    end

    // assign escrita = (estado_atual == CHECA) && (addr_ff == endereco_local) && !operacao;

    // ------------------------------------------------------------------
    // Caminho de dados: contador, addr_ff (2.3) e operacao (2.4)
    // ------------------------------------------------------------------
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            cnt      <= 3'd0;
            addr_ff  <= 7'd0;
            operacao <= 1'b0;
        end else begin
            // contador zerado fora de ADDR e em (repeated) start
            if (estado_atual != ADDR || start_cond)
                cnt <= 3'd0;
            else if (sobe_scl)
                cnt <= cnt + 3'd1;

            // 7 bits de endereco, MSB primeiro (1o bit termina no indice 6)
            if (estado_atual == ADDR && sobe_scl && !start_cond)
                addr_ff <= {addr_ff[5:0], sda};

            // 8o bit: operacao
            if (estado_atual == OPER && sobe_scl && !start_cond)
                operacao <= sda;
        end
    end

    // ------------------------------------------------------------------
    // 2.6 Pulso de Stop (1 ciclo de clk, registrado para evitar glitch)
    // ------------------------------------------------------------------
    always_ff @(posedge clk or posedge reset) begin
        if (reset) stop <= 1'b0;
        else       stop <= stop_cond;
    end

endmodule
