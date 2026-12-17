module milstd_1553_topo (
    input logic clk_m, // 16 MHz, superior ao clock base do codificador/decodificador
    input logic reset_m, // reset ativo alto, síncrono ao clock clk_m
    
    // Interface de recepção - sinais sincronos a clk_m
    output logic dado_valido, // direto do decodificador_manchester 
    output logic [15:0] dado, // direto do decodificador_manchester 
    output logic sync,  // direto do decodificador_manchester 
    output logic paridade_ok,     // direto do decodificador_manchester .

    // Interface de transmissão:
    input logic clk_d, // clock somente da entrada de dados, pode ser 1 MHz a 100 MHz
    input logic reset_d, // reset ativo alto, síncrono ao clock clk_d// sinais a seguir são síncronos ao clock clk_d
    input logic [15:0] dados_tx, // entrada de dados para a fila de transmissão corresponde aos bits entre sync e 
    //paridade na palavra, sem diferenciaros campos das palavras de comando e status.
    
    input logic tx_dv, // sinalização ativa alta de dado válido para transmissão - ficará ativo de 1 a 16 vezes antes de sinalizar tx_inicia ser ativado
    // na primeira vez que for ativado corresponderá ao que deve ser transmitido na palavra (word) tipo comando (command word), 
    //o restantetipo dado (data word) com objetivo de formar uma fila de tudo o que deve ser transmitido
    
    input logic tx_inicia, // sinalização ativa alta que dá gatilho para começar a transmissão do pacote quando permanecer por 1 ciclo de clk_d alta.
    // tx_dv e tx_inicia nunca estarão ativo simultaneamente
    
    output logic tx_pronto // sinaliza que terminou a transmissão de todas as palavras, ativo por 1 ciclo de clk_d
    );

    localparam DEPTH = 16;
    localparam ADDR_WIDTH = 4;


    // Inuput COD
    logic [16-1:0] palavra;

    // Permite escrita e leitura na fifo
    logic wr_en 
    assign wr_en = tx_dv;
    logic rd_en;
    
    // Entrada e Saída da FIFO
    // logic [DATA_WIDTH-1:0] fifo_in, fifo_out;

    // Informa se a FIFO está cheia ou vazia 
    logic full, empty;

    // Ponteiros de escrita e leitura da FIFO
    logic [ADDR_WIDTH-1:0] wr_ptr, rd_ptr;

    // FIFO de 16 palavras de 16 bits
    logic [DEPTH-1:0] FIFO [0:DEPTH-1];

    // Contador de elementos na FIFO
    logic [ADDR_WIDTH:0] count;

    // Flags
    assign empty = (count == 0);
    assign full  = (count == DEPTH);


    // Escrita na FIFO
    always_ff @( posedge clk_d ) begin : block_write_FIFO
        if (reset_d) begin
            wr_ptr <= '0;
        end else begin
            if(wr_en && !full) begin
                FIFO[wr_ptr] <= dados_tx;

                // atualização do ponteiro de escrita
                if (wr_ptr == DEPTH) begin
                    wr_ptr <= '0;
                end else begin
                    wr_ptr <= wr_ptr + 1;
                end
            end
        end
    end


    // Leitura na FIFO
    always_ff @( posedge clk_m ) begin : block_read_FIFO
        if (reset_m) begin
            rd_ptr <= '0;
            palavra <= 16'd0;
            rd_en <= '0;
        end else begin
            if (!tx_dv && tx_inicia) begin
                rd_en <= '1;
            end else if (tx_pronto) begin
                rd_en <= '0;
            end

            if(rd_en && !empty) begin
                palavra <= FIFO[rd_ptr];

                // atualização do ponteiro de leitura
                if(rd_ptr == DEPTH) begin
                    rd_ptr <= '0;
                end else begin
                    rd_ptr <= rd_ptr + 1;
                end
            end
        end
    end

    // Contagem de elementos
    always_ff @( posedge clk_d ) begin : block_counter
        if (reset_d) begin
            count <= '0;
        end else begin
            if(wr_en && !full)begin
                count <= count + 1;
            end else if (rd_ptr && !empty) begin
                count <= count - 1;
            end else begin
                count <= count;
            end
        end
    end


    // Codificador
    codificador_manchester dut_cod (
        .clk(clk_m),
        .reset(reset_m),
        .bits(palavra),
        .sync_t(),
        .gatilho(),
        .TX(),
        .TX_n(),
        .sync()
    );

    // Decodificador
    decodificador_manchester dut_dec (
        .clk(),
        .reset(),
        .RX(),
        .RX_n(),
        .dado_valido(),
        .dado(),
        .sync(),
        .paridade_ok()
    );


endmodule