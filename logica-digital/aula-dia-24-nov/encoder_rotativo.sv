module encoder_rotativo (
    input logic clk,
    input logic reset,
    input logic a, b,
    output logic passo_a, passo_b,
    output logic volta_a, volta_b
);
    
    typedef enum logic [3:0] { 
        IDLE,
        START,
        // AB_00,
        A_10,
        A_11,
        A_01,
        PULSO_A,
        B_01,
        B_11,
        B_10, 
        PULSO_B
    } state_t;

    state_t estado_atual, proximo_estado;

    logic signed [5:0] saldo;

    always_ff @( posedge clk ) begin : blockName
        if (reset) begin
            estado_atual <= IDLE;
        end else begin
            estado_atual <= proximo_estado;
        end
    end

    logic [1:0] ab;
    assign ab = {a, b};

    always_comb begin
        proximo_estado = estado_atual;
        case (estado_atual)
            IDLE:  proximo_estado = START;

            START: begin
                if      (ab == 2'b10) proximo_estado = A_10;
                else if (ab == 2'b01) proximo_estado = B_01;
            end

            // Sentido A: 00 -> 10 -> 11 -> 01 -> 00
            A_10: begin
                if      (ab == 2'b10) proximo_estado = A_10;
                else if (ab == 2'b11) proximo_estado = A_11;
                else                  proximo_estado = START;
            end
            A_11: begin
                if      (ab == 2'b11) proximo_estado = A_11;
                else if (ab == 2'b01) proximo_estado = A_01;
                else                  proximo_estado = START;
            end
            A_01: begin
                if      (ab == 2'b01) proximo_estado = A_01;
                else if (ab == 2'b00) proximo_estado = PULSO_A;
                else                  proximo_estado = START;
            end
            PULSO_A: proximo_estado = START;

            // Sentido B: 00 -> 01 -> 11 -> 10 -> 00
            B_01: begin
                if      (ab == 2'b01) proximo_estado = B_01;
                else if (ab == 2'b11) proximo_estado = B_11;
                else                  proximo_estado = START;
            end
            B_11: begin
                if      (ab == 2'b11) proximo_estado = B_11;
                else if (ab == 2'b10) proximo_estado = B_10;
                else                  proximo_estado = START;
            end
            B_10: begin
                if      (ab == 2'b10) proximo_estado = B_10;
                else if (ab == 2'b00) proximo_estado = PULSO_B;
                else                  proximo_estado = START;
            end
            PULSO_B: proximo_estado = START;

            default: proximo_estado = START;
        endcase
    end

    assign passo_a = (estado_atual == PULSO_A);
    assign passo_b = (estado_atual == PULSO_B);


    assign volta_a = passo_a && (saldo ==  6'sd15);
    assign volta_b = passo_b && (saldo == -6'sd15);
    
    always_ff @(posedge clk) begin
        if (reset) begin
            saldo <= '0;
        end else if (passo_a) begin
            saldo <= volta_a ? 6'sd0 : saldo + 6'sd1;
        end else if (passo_b) begin
            saldo <= volta_b ? 6'sd0 : saldo - 6'sd1;
        end
    end

endmodule