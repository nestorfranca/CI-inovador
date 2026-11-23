module semaforo_2 (
    input  logic clk,
    input  logic rst_n,
    input  logic pulso,
    
    output logic rua_1_verde, rua_1_amarelo, rua_1_vermelho, 
    output logic rua_2_verde, rua_2_amarelo, rua_2_vermelho
    
    // adicione suas entradas e saídas aqui
);

    typedef enum logic [1:0] {
        verm_1_verd_2 = 2'b00,
        verm_1_amar_2 = 2'b01,
        verd_1_verm_2 = 2'b10,
        amar_1_verm_2 = 2'b11
    } estado_t;

    estado_t estado_atual, proximo_estado;

    // Registrador de estado
    always_ff @(posedge clk) begin
        if (rst_n)
            estado_atual <= verm_1_verd_2;
        else
            estado_atual <= proximo_estado;
    end

    // Lógica de transição
    always_comb begin
        proximo_estado = estado_atual;

        case (estado_atual)
            verm_1_verd_2: begin
                if (pulso)
                    proximo_estado = verm_1_amar_2;
            end

            verm_1_amar_2: begin
                if (pulso)
                    proximo_estado = verd_1_verm_2;
            end

            verd_1_verm_2: begin
                if (pulso)
                    proximo_estado = amar_1_verm_2;
            end

            amar_1_verm_2: begin
                if (pulso)
                    proximo_estado = verm_1_verd_2;
            end

            default: proximo_estado = verm_1_verd_2;
        endcase
    end

    // Lógica de saída
    always_comb begin
        // valores padrão das saídas aqui
        rua_1_verde     = 1'b0;
        rua_1_amarelo   = 1'b0;
        rua_1_vermelho  = 1'b0;
        rua_2_verde     = 1'b0;
        rua_2_amarelo   = 1'b0;
        rua_2_vermelho  = 1'b0;

        case (estado_atual)
            verm_1_verd_2: begin
                rua_1_vermelho  = 1'b1;
                rua_2_verde     = 1'b1;
            end
                
            verm_1_amar_2: begin
                rua_1_vermelho  = 1'b1;
                rua_2_amarelo   = 1'b1;    
            end 

            verd_1_verm_2: begin
                rua_1_verde     = 1'b1;
                rua_2_vermelho  = 1'b1;
            end

            amar_1_verm_2: begin
                rua_1_amarelo   = 1'b1;
                rua_2_vermelho  = 1'b1;
            end

            default: begin
                rua_1_vermelho  = 1'b1;
                rua_2_verde     = 1'b1;
            end

        endcase
    end

endmodule