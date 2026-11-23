module dec_i2c (
    input   logic   clk, reset, sda, scl, pronto,
    input   logic   [6:0]   endereco_local,

    output  logic   [6:0]   endereco_recebido,
    output  logic           operacao, escrita, stop
);                             

    logic start_cond, stop_cond; // devem permanecer ativos por um ciclo de clk

    logic sobe_scl; // Tera nivel logico alto por 1 ciclo 

    logic [6:0] addr_ff; 

    always_ff @( posedge clk ) begin 
        if (reset) begin
            
        end
    end

endmodule
