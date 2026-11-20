module memory (
    input   logic           clk, write,
    input   logic   [7:0]   address_in, mem_in_RDM,
    output  logic   [7:0]   mem_out_RDM
);  
    // blk_mem_gen_0 bram_inst (
    //     .clka  (clk),
    //     .wea   (write),
    //     .addra (address_in),
    //     .dina  (mem_in_RDM),
    //     .douta (mem_out_RDM)
    // );

    logic [7:0] memory_array [0:255];

    string hex_file;

    initial begin
        if (!$value$plusargs("HEX=%s", hex_file))
            hex_file = "../bit_test/program_sub.hex";    // padrão, relativo a testbench/
        $readmemh(hex_file, memory_array);
    end
    
    // assign mem_out_RDM = memory_array[address_in];           // leitura combinacional

    always_ff @(negedge clk) begin
        if (write) begin
            memory_array[address_in] <= mem_in_RDM; // escrita no clock
        end
        mem_out_RDM <= memory_array[address_in];  
    end
endmodule