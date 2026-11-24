// -----------------------------------------------------------------------------
// dec_i2c : decodificador de endereco/operacao I2C (sintetizavel)
// -----------------------------------------------------------------------------
module dec_i2c (
    input  logic       clk,              // clock do sistema (10 ns)
    input  logic       reset,            // reset ativo alto (sincrono)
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
    // Sincronizacao das entradas assincronas (2 FFs) + valor anterior
    // ------------------------------------------------------------------
    logic sda_m, scl_m;      // 1o estagio
    logic sda_s, scl_s;      // 2o estagio (sincronizado)
    logic sda_d, scl_d;      // valor anterior (para deteccao de borda)

    always_ff @(posedge clk) begin
        if (reset) begin
            sda_m <= 1'b1; scl_m <= 1'b1;
            sda_s <= 1'b1; scl_s <= 1'b1;
            sda_d <= 1'b1; scl_d <= 1'b1;
        end else begin
            sda_m <= sda;   scl_m <= scl;
            sda_s <= sda_m; scl_s <= scl_m;
            sda_d <= sda_s; scl_d <= scl_s;
        end
    end

    // ------------------------------------------------------------------
    // 2.2 Deteccao de Start, Stop e borda de subida de SCL (pulsos de 1 clk)
    //   Start: SDA cai (1->0) com SCL em nivel alto
    //   Stop : SDA sobe (0->1) com SCL em nivel alto
    // ------------------------------------------------------------------
    logic start_cond, stop_cond, sobe_scl;

    always_ff @(posedge clk) begin
        if (reset) begin
            start_cond <= 1'b0;
            stop_cond  <= 1'b0;
            sobe_scl   <= 1'b0;
        end else begin
            start_cond <= scl_s &  scl_d &  sda_d & ~sda_s;
            stop_cond  <= scl_s &  scl_d & ~sda_d &  sda_s;
            sobe_scl   <= scl_s & ~scl_d;
        end
    end

    // ------------------------------------------------------------------
    // 2.3 / 2.4 / 2.5 Maquina de estados
    // ------------------------------------------------------------------
    typedef enum logic [1:0] {
        IDLE,       // aguarda Start (com pronto = 1)
        ADDR,       // captura os 7 bits de endereco (MSB primeiro)
        OPER,       // captura o 8o bit (operacao)
        WAIT_STOP   // ACK/dados ignorados; aguarda Stop
    } estado_t;

    estado_t estado;
    logic [2:0] cnt;                // bits de endereco ja recebidos
    logic [6:0] addr_ff;

    assign endereco_recebido = addr_ff;

    always_ff @(posedge clk) begin
        if (reset) begin
            estado   <= IDLE;
            cnt      <= 3'd0;
            addr_ff  <= 7'd0;
            operacao <= 1'b0;
            escrita  <= 1'b0;
        end else begin
            escrita <= 1'b0;        // padrao: pulso de 1 ciclo

            case (estado)
                IDLE: begin
                    if (start_cond && pronto) begin
                        cnt    <= 3'd0;
                        estado <= ADDR;
                    end
                end

                ADDR: begin
                    if (start_cond) begin           // repeated start
                        cnt <= 3'd0;
                    end else if (stop_cond) begin
                        estado <= IDLE;
                    end else if (sobe_scl) begin
                        addr_ff <= {addr_ff[5:0], sda_s}; // 1o bit -> indice 6
                        if (cnt == 3'd6) begin
                            cnt    <= 3'd0;
                            estado <= OPER;
                        end else begin
                            cnt <= cnt + 3'd1;
                        end
                    end
                end

                OPER: begin
                    if (start_cond) begin
                        cnt    <= 3'd0;
                        estado <= ADDR;
                    end else if (stop_cond) begin
                        estado <= IDLE;
                    end else if (sobe_scl) begin
                        operacao <= sda_s;
                        // 2.5: endereco igual ao local e operacao em nivel baixo
                        escrita  <= (addr_ff == endereco_local) && !sda_s;
                        estado   <= WAIT_STOP;
                    end
                end

                WAIT_STOP: begin
                    if (start_cond) begin
                        cnt    <= 3'd0;
                        estado <= ADDR;
                    end else if (stop_cond) begin
                        estado <= IDLE;
                    end
                end

                default: estado <= IDLE;
            endcase
        end
    end

    // ------------------------------------------------------------------
    // 2.6 Pulso de Stop (1 ciclo de clk)
    // ------------------------------------------------------------------
    assign stop = stop_cond;

endmodule