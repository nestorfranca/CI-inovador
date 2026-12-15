module decodificador_manchester (
    input   logic           clk,            // 16 MHz
    input   logic           reset,          // reset ativo alto
    input   logic           RX,             // barramento em nivel alto (do transceiver)
    input   logic           RX_n,           // barramento em nivel baixo (do transceiver)
    output  logic           dado_valido,    // 1 ciclo quando uma palavra completa foi recebida
    output  logic   [15:0]  dado,           // dado recebido, valido junto com dado_valido
    output  logic           sync,           // tipo de sync: 1 = comando/status, 0 = dado
    output  logic           paridade_ok     // paridade correta, valida junto com dado_valido
);

    typedef enum logic [2:0] { START, RX1, RXN1, SYNC_CMD, SYNC_DATA, RECEBE } estado_t;

    estado_t prox_estado, estado_atual;

    logic [16:0] dado_reg;      // 16 bits de dado + 1 de paridade (MSB primeiro)

    logic [4:0] count_cicle;    // ciclos desde a ultima referencia
    logic [4:0] n_bits;         // bordas do meio aceitas na palavra
    logic [4:0] n1;             // duracao medida do 1o nivel do sync

    logic RX_sinc, RXN_sinc;    // entradas sincronizadas (evita metastabilidade)
    logic RX_ant,  RXN_ant;     // valores do ciclo anterior (deteccao de borda)

    logic bit_novo;
    logic borda;                // borda do meio de um bit, ja filtrada
    logic tipo_sync;            // tipo do sync guardado: 1 = comando/status, 0 = dado

    // Sincronizadores e atrasos: ficam FORA do reset para nunca ficarem em x
    always_ff @(posedge clk) begin
        RX_sinc  <= RX;
        RXN_sinc <= RX_n;
        RX_ant   <= RX_sinc;
        RXN_ant  <= RXN_sinc;
    end

    // Registrador de estado
    always_ff @(posedge clk) begin
        if (reset) estado_atual <= START;
        else       estado_atual <= prox_estado;
    end

    assign bit_novo = (RX_ant & ~RX_sinc) | (~RXN_ant & RXN_sinc);

    // Contadores e registrador de deslocamento
    always_ff @(posedge clk) begin
        if (reset || estado_atual == START) begin
            n1          <= 5'd0;
            count_cicle <= 5'd0;
            n_bits      <= 5'd0;
            dado_reg    <= 17'd0;
        end else begin
            case (estado_atual)
                RX1, RXN1: begin                      // mede o 1o nivel do sync
                    if (n1 != 5'd31) n1 <= n1 + 5'd1; // satura (evita dar a volta)
                    count_cicle <= 5'd0;
                end
                SYNC_CMD, SYNC_DATA: begin            // conta o 2o nivel (mesma duracao)
                    if (count_cicle == n1) count_cicle <= 5'd8;  // entra no RECEBE
                    else                   count_cicle <= count_cicle + 5'd1;
                end
                RECEBE: begin
                    if (borda && n_bits < 5'd17) begin
                        count_cicle <= 5'd0;                       // realinha na borda do meio
                        n_bits      <= n_bits + 5'd1;
                        dado_reg    <= {dado_reg[15:0], bit_novo};   // bit = nivel antes da borda
                    end else if (count_cicle != 5'd31)
                        count_cicle <= count_cicle + 5'd1;
                end
                default: ;
            endcase
        end
    end

    // Borda do meio: so vale se chegar com count entre 12 e 20 (antes disso e fronteira).
    // Compara o sinal sincronizado com o ciclo anterior: dura 1 ciclo.
    assign borda = ((RX_sinc != RX_ant) || (RXN_sinc != RXN_ant))
                   && (count_cicle >= 5'd12) && (count_cicle <= 5'd20);

    // Guarda o tipo do sync para usar no dado_valido
    always_ff @(posedge clk) begin
        if (reset)                           tipo_sync <= 1'b0;
        else if (estado_atual == SYNC_CMD)   tipo_sync <= 1'b1;
        else if (estado_atual == SYNC_DATA)  tipo_sync <= 1'b0;
    end

    // Proximo estado
    always_comb begin
        prox_estado = estado_atual;

        case (estado_atual)

            START: begin
                if (RX_sinc && ~RXN_sinc)       prox_estado = RX1;
                else if (~RX_sinc && RXN_sinc)  prox_estado = RXN1;
            end

            // sync de comando: RX alto, depois RX_n alto
            RX1: begin
                if (RX_sinc && ~RXN_sinc) begin
                    if (n1 > 5'd30) prox_estado = START;               // longo demais
                end else if (~RX_sinc && RXN_sinc) begin
                    if (n1 >= 5'd18) prox_estado = SYNC_CMD;           // duracao valida
                    else             prox_estado = START;              // curto: ruido
                end else
                    prox_estado = START;
            end

            // sync de dado: RX_n alto, depois RX alto
            RXN1: begin
                if (~RX_sinc && RXN_sinc) begin
                    if (n1 > 5'd30) prox_estado = START;
                end else if (RX_sinc && ~RXN_sinc) begin
                    if (n1 >= 5'd18) prox_estado = SYNC_DATA;
                    else             prox_estado = START;
                end else
                    prox_estado = START;
            end

            SYNC_CMD: begin
                if (count_cicle == n1)             prox_estado = RECEBE;
                else if (RX_sinc == RXN_sinc)      prox_estado = START;  // invalido
            end

            SYNC_DATA: begin
                if (count_cicle == n1)             prox_estado = RECEBE;
                else if (RX_sinc == RXN_sinc)      prox_estado = START;
            end

            RECEBE: begin
                if (n_bits == 5'd17) begin
                    if (count_cicle == 5'd8) prox_estado = START;      // fim da 2a metade
                end else if (count_cicle > 5'd20 || RX_sinc == RXN_sinc) begin
                    prox_estado = START;                               // palavra interrompida
                end
            end

            default: prox_estado = START;
        endcase
    end

    // Saidas: validas por 1 ciclo quando a 17a borda foi aceita e a 2a metade terminou
    always_comb begin
        dado_valido = 1'b0;
        dado        = 16'd0;
        sync        = 1'b0;
        paridade_ok = 1'b0;

        if (estado_atual == RECEBE) begin
            if (n_bits == 5'd17 && count_cicle == 5'd8) begin
                dado_valido = 1'b1;
                dado        = dado_reg[16:1];   // o bit 0 e a paridade
                sync        = tipo_sync;
                paridade_ok = ^dado_reg;        // paridade impar: total de uns (com a paridade) e impar
            end
        end
    end

endmodule