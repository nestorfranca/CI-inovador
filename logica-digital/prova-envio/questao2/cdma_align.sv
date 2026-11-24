module cdma_align (
    input   logic           clk,
    input   logic           reset,
    input   logic           di,
    input   logic    [7:0]  padrao, // valor a ser comparado

    output  logic           encontrado,
    output  logic    [9:0]  atraso
    // adicione suas entradas e saídas aqui
);

    typedef enum logic [1:0] {
        IDLE,
        ADDR,
        CHECA
    } estado_t;

    estado_t estado_atual, proximo_estado;

    // Registrador de estado
    always_ff @(posedge clk) begin
        if (reset)
            estado_atual <= IDLE;
        else
            estado_atual <= proximo_estado;
    end

    logic [2:0] cont_6; // conta quandtos bits foram validos
    logic [7:0] addr_ff; // armazena a entrada

    logic sample_en;
    logic di_d;
    logic [3:0] cont_8;

    // Lógica de transição
    always_comb begin
        proximo_estado = estado_atual;

        case (estado_atual)
            IDLE: begin
                proximo_estado = ADDR;
            end

            ADDR: begin
                if (cont_6 )
                    proximo_estado = ADDR;
                else 
                    proximo_estado = CHECA;
            end

            CHECA: begin
                proximo_estado = ADDR;
            end

            default: proximo_estado = IDLE;
        endcase
    end

    // Logica de saida do encontrado
    assign encontrado = (estado_atual == CHECA) && (addr_ff == padrao);


    // ------------------------------------------------------------------
    // Caminho de dados: contador, addr_ff
    // ------------------------------------------------------------------
    always_ff @(posedge clk) begin
        if (reset) begin
            cont_6   <= 3'd0;
            addr_ff  <= 8'd0;
            di_d <= 1'b1;
            cont_8 <= 4'd0;
            sample_en <= '0;
        end else begin
            // contador zerado fora de ADDR e em (repeated) start

            cont_8 <= cont_8 + 1;
            if (cont_8 == 4'd8) begin
                sample_en <= '0;
            end

            di_d <= di;
            if (di_d != di)
                sample_en <= 1;

            if (estado_atual != ADDR)
                cont_6 <= 3'd0;
            else if (sample_en == 3'd4) begin
                cont_6 <= cont_6 + 3'd1;
                addr_ff <= {addr_ff[6:0], di};
            end
        end
    end
endmodule