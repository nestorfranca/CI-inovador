module memory (
    input   logic           clk, rst, write,
    input   logic           carga_REM, sel,
    input   logic   [7:0]   address_pc, address_RDM,
    input   logic   [7:0]   mem_in_RDM,
    output  logic   [7:0]   mem_out_RDM
);

    logic   [7:0]   address_in, address_mem, bram_addr;

    assign address_in = sel ? address_RDM : address_pc;

    // REM: guarda o endereço (usado na escrita)
    always_ff @(posedge clk) begin
        if (rst)            address_mem <= 8'b0;
        else if (carga_REM) address_mem <= address_in;
    end

    // endereço da BRAM: "próximo valor" da REM
    assign bram_addr = carga_REM ? address_in : address_mem;

    blk_mem_gen_0 bram_inst (
        .clka  (clk),
        .wea   (write),
        .addra (bram_addr),
        .dina  (mem_in_RDM),
        .douta (mem_out_RDM)
    );

endmodule