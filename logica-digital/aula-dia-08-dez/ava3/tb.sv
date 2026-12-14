`timescale 1ns/10ps

module tb;
    logic       clk = 0;
    logic       reset = 1;
    logic [7:0] dado;
    logic       fim;
    int         escritas = 0; // Quantidade de dados escritos 

    sram_ava3 dut (.clk(clk), .reset(reset), .dado(dado), .fim(fim));

    always #5 clk = ~clk;   // 100 MHz

    // Confere cada escrita
    always @(posedge clk)
        if (!reset && (dut.estado_atual == 3'd1)) begin
            $display("%t escrita adr=%h dado=%h", $time, dut.address_memory, dut.data_memory);
            if (dut.address_memory != 8'hE0 + escritas || dut.data_memory != 8'hE0 + escritas)
                $error("escrita incorreta");
            escritas <= escritas + 1;
        end

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars(0, tb);

        repeat (110) @(negedge clk); // Espera a memoria se estabilizar 
        $display("=================Inicio da simulação=================");
        reset = 0;

        wait (fim === 1);
        $display("===================Fim da simulação==================\n");

        @(negedge clk);
        $display("=====================================================");
        $display("Dado lido do endereço %h = %h",dut.LEITURA, dado);
        $display("Quantidade de escritas na memória = %0d", escritas);
        $display("=====================================================");
        
        if (escritas != 20) $error("esperadas 20 escritas");

        $finish;
    end

    initial begin
        #2000 $fatal(1, "timeout");
    end
endmodule