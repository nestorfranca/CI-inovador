module memory (
    input   logic           clk, write,
    input   logic   [7:0]   address_in, mem_in_RDM,
    output  logic   [7:0]   mem_out_RDM
);
    logic [7:0] memory_array [0:255];

    initial $readmemh("./bit_test/program.hex", memory_array);

    assign mem_out_RDM = memory_array[address_in];           // leitura combinacional

    always_ff @(posedge clk)
        if (write) begin
            memory_array[address_in] <= mem_in_RDM;   // escrita no clock
        end
endmodule