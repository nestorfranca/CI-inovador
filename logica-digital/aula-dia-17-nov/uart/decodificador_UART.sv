module descodificador_UART (
    input   logic           clk, reset,
    input   logic           RX, // dado recebido
    output  logic   [7:0]   dado,
    output  logic           paridade, dv
);
    
    typedef enum logic [2:0] { 
        IDLE, START, DADOS, PARIDADE, STOP
    } state;

    state estado_atual, proximo_estado;

    always_ff @( posedge clk ) begin : blockName
        if (reset) begin
            estado_atual <= IDLE;
        end else begin
            estado_atual <= proximo_estado;
        end
    end

endmodule