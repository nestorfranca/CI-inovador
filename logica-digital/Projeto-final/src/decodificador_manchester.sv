module decodificador_manchester (
    input   logic           clk,            // 16 MHz
    input   logic           reset,          // reset ativo alto
    input   logic           RX,             // indicador que barramento está em nível de tensão alto, recebido do transceiver
    input   logic           RX_n,           // indicador que barramento está em nível de tensão baixo, recebido do transceiver
    output  logic           dado_valido,    // ativo alto por 1 ciclo de clock quando uma palavra completa (sync+16 bits+paridade) foi recebida, mesmo que aparidade esteja errada deve ser sinalizada
    output  logic   [15:0]  dado,           // dado recebido registrado, valido durante a sinalização de dado_valido.
    output  logic           sync,           // tipo de sync detectado - 1 = comando/status ou 0 = dado , sinal valido durante a sinalização de dado_valido.
    output  logic           paridade_ok     // se paridade estiver correta, valido durante a sinalização de dado_valido.);
);

    typedef enum logic [2:0] { START, RX1, RX1, SYNC_CMD, SYNC_DATA, RECEBE } estado_t;

    estado_t prox_estado, estado_atual;

    logic [4:0] count_cicle;
    logic [4:0] n_bits;
    logic [4:0] n1;

    logic RX_ant, RXN_ant;

    always_ff @( posedge clk ) begin
        if (reset) begin
            estado_atual <= START;
        end else begin
            estado_atual <= prox_estado;

            
        end
    end

    always_ff @( posedge clk ) begin : block_counter_cicles
        if (reset || START) begin
            n1           <= 5'd0;
            count_cicle  <= 5'd0;
            n_bits       <= 5'd0;
        end else if (estado_atual == SYNC_CMD || estado_atual == SYNC_DATA) begin
            count_cicle <= 5'd0;
        end else begin
            if (estado_atual == RX1 || estado_atual == RXN1) begin
                n1 <= n1 = 1;
            end

            if (estado_atual == SYNC_CMD || estado_atual == SYNC_DATA) begin
                count_cicle <= count_cicle + 1;
            end
        
            if ( estado_atual == RECEBE) begin
                n_bits <= n_bits + 1;
            end
        end
    end

    always_comb begin 
        prox_estado = estado_atual;

        case (estado_atual) 

            START: begin
                if (RX && ~RX_n) prox_estado = RX1;
                else if (~RN && RX_n) prox_estado = RXN1;
            end

            RX1: begin 
                if (RX && ~RX_n) prox_estado = estado_atual;
                else if (~RN && RX_n) prox_estado = SYNC_CMD;
                else prox_estado = START;
            end

            RXN1: begin
                if (~RX && RX_n) prox_estado = estado_atual;
                else if (RN && ~RX_n) prox_estado = SYNC_CMD;
                else prox_estado = START;                
            end

            SYNC_CMD: begin
                if(count_cicle == n1) begin
                    prox_estado = RECEBE;
                end else if(RX == RX_n) begin
                    prox_estado = START;
                end
            end

            SYNC_DATA: begin
                if (count_cicle == n1) begin
                    prox_estado = RECEBE;
                end else if (Rx == RXN) begin
                    prox_estado = START;
                end
            end

            RECEBE: begin
                if(n_bits == 16) prox_estado = START;
            end

            default: prox_estado = START;
             
        endcase
    end

    always_comb begin
        

        case (estado_atual)
            START: begin
                
            end 

            RX1: begin
                
            end

            RXN1: begin
                
            end

            SYNC_CMD: begin
                
            end

            SYNC_DATA: begin
                
            end

            RECEBE: begin
                
            end
            
            default: 
        endcase
    end

endmodule