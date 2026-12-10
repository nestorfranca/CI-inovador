module codificador_manchester (
    input  logic        clk, // 16 MHz, superior ao clock base do codificador
    input  logic        reset, // reset ativo alto
    input  logic [15:0] bits, // parte da palavra - word - pode ser dado, status ou comando - utilizado seguindo MSB first (o bit mais significativo vai primeiro)
    input  logic        sync_t, // tipo de sync gerar - 1 = comando/status ou 0 = dado
    input  logic        gatilho, // ativo em nível alto, indica que um palavra - word - deve ser codificada usando bits e sync_t
    output logic        TX, // saida codificada, ativo em nível alto leva o barramento para tensão mais positiva
    output logic        TX_n, // saida codificada, ativo em nível alto leva o barramento para tensão mais negativa
    output logic        sync // em nível alto enquanto sync está sendo gerado
);
    
    logic [3:0] count;

    logic [4:0] count_c;
    logic [16:0] reg_palavra;
    logic tx_c, tx_n_c, sync_c;
    // assign reg_palavra = {bits, ~(^bits)};

    typedef enum logic [3:0] { START, SYNC_0_1, SYNC_0_2, SYNC_0_3, SYNC_1_1, SYNC_1_2, SYNC_1_3, BIT1_1, BIT1_2, BIT0_1, BIT0_2 } estado_t;

    estado_t estado_atual, prox_estado;

    always_ff @(posedge clk)
    if (reset || estado_atual == START)
        count <= 4'd0;
    else
        count <= count + 4'd1;

    // Registrador de estado
    always_ff @( posedge clk ) begin
        if ( reset ) begin
            estado_atual <= START;
            reg_palavra  <= 17'd0;
            count_c      <= 5'd0;
        end else begin

            if (estado_atual == START && gatilho) begin
                reg_palavra <= {bits, ~(^bits)};
                count_c     <= 5'd0;
            end else if ((estado_atual == BIT1_2 || estado_atual == BIT0_2) && count == 15) begin
                reg_palavra <= {reg_palavra[15:0], 1'b0};
                count_c     <= count_c + 5'd1;
            end

            estado_atual <= prox_estado;
        end
    end

    // Saídas registradas
    always_ff @(posedge clk) begin
        if (reset) begin
            TX   <= 1'b0;
            TX_n <= 1'b0;
            sync <= 1'b0;
        end else begin
            TX   <= tx_c;
            TX_n <= tx_n_c;
            sync <= sync_c;
        end
    end

    // Lógica de transição 
    always_comb begin
        prox_estado = estado_atual;

        case(estado_atual)
            
            START: begin
                if ( gatilho && (sync_t == 0) ) prox_estado = SYNC_0_1;
                else if ( gatilho && (sync_t == 1) ) prox_estado = SYNC_1_1;
                else prox_estado = START;
            end 

            SYNC_0_1: begin
                if (count == 15) begin
                    prox_estado = SYNC_0_2;
                end
            end 
            
            SYNC_0_2: begin
                if (count == 15) begin
                    prox_estado = SYNC_0_3;
                end
            end 
            
            SYNC_0_3: begin
                if (count == 15) begin
                    prox_estado = reg_palavra[16] ? BIT1_1 : BIT0_1;
                end
            end 
            
            SYNC_1_1: begin
                if (count == 15) begin
                    prox_estado = SYNC_1_2;
                end                 
            end 
            
            SYNC_1_2: begin
                if (count == 15) begin 
                    prox_estado = SYNC_1_3;
                end
            end 
            
            SYNC_1_3: begin
                if (count == 15) begin
                    prox_estado = reg_palavra[16] ? BIT1_1 : BIT0_1;
                end
            end 
            
            BIT1_1: begin
                if ( count == 7 ) begin
                    prox_estado = BIT1_2;
                end
            end 
            
            BIT1_2: begin
                if (count == 15) begin
                    if (count_c == 16)           prox_estado = START;
                    else if (reg_palavra[15])    prox_estado = BIT1_1;
                    else                         prox_estado = BIT0_1;
                end
            end 
            
            BIT0_1: begin
                if ( count == 7 ) begin
                    prox_estado = BIT0_2;
                end
            end 
            
            BIT0_2: begin
                if (count == 15) begin
                    if (count_c == 16)           prox_estado = START;
                    else if (reg_palavra[15])    prox_estado = BIT1_1;
                    else                         prox_estado = BIT0_1;
                end 
            end

            default: prox_estado = START;
        endcase
    end

    // Lógica de saída
    always_comb begin
        tx_c = 1'b0;
        tx_n_c = 1'b0;
        sync_c = 1'b0;

        case(estado_atual)

            SYNC_0_1: begin
                tx_n_c = 1'b1;
                sync_c = 1'b1;
            end 
            
            SYNC_0_2: begin
                tx_c   = count[3];
                tx_n_c = ~count[3];
                sync_c = 1'b1;
            end
            
            SYNC_0_3: begin
                tx_c = 1'b1;
                sync_c = 1'b1;
            end 
            
            SYNC_1_1: begin
                tx_c = 1'b1;
                sync_c = 1'b1;
            end 
            
            SYNC_1_2: begin
                tx_c   = ~count[3];
                tx_n_c = count[3];
                sync_c = 1'b1;
            end
            
            SYNC_1_3: begin
                tx_n_c = 1'b1;
                sync_c = 1'b1;
            end 
            
            BIT1_1: begin
                tx_c = 1'b1;
            end 
            
            BIT1_2: begin
                tx_n_c = 1'b1;
            end 
            
            BIT0_1: begin
                tx_n_c = 1'b1;
            end 
            
            BIT0_2: begin
                tx_c = 1'b1;
            end

            default: begin
                tx_c = 1'b0;
                tx_n_c = 1'b0;
                sync_c = 1'b0;
            end
        endcase
    end

endmodule