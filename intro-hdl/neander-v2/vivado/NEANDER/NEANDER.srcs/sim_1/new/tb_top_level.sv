
`timescale 1ns / 1ps

module tb_top_level;

    logic clk;
    logic rst_n;

    // Instancia o Neander
    top_level dut (
        .clk   (clk),
        .rst_n   (rst_n)
    );

    // Clock de 100 MHz
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    // Teste do processador
    initial begin

        $display("==================================");
        $display(" INICIO DA SIMULACAO - NEANDER");
        $display("==================================");

        // Aplica reset ativo baixo
        rst_n = 1'b0;

        repeat (3) @(posedge clk);
        #1;

        // Verifica os registradores
        if (dut.AC_out !== 8'h00)
            $error("ERRO: AC nao foi resetado!");

        if (dut.next_address !== 8'h00)
            $error("ERRO: PC nao foi resetado!");

        if (dut.mem_address !== 8'h00)
            $error("ERRO: REM nao foi resetado!");

        if (dut.data_RDM !== 8'h00)
            $error("ERRO: RDM nao foi resetado!");

        if (dut.controler_inst.instruction_reg !== 4'h0)
            $error("ERRO: RI nao foi resetado!");

        $display("Reset aplicado com sucesso!");

        // Libera o reset
        @(negedge clk);
        rst_n = 1'b1;

        $display("Inicio da execucao do Neander!");

        // Executa por 500 ciclos
        repeat (500) begin

            @(posedge clk);
            #1;

            $display(
                "T=%0t | PC=%h | REM=%h | RDM=%h | AC=%h | RI=%h | RT=%b | ULA=%h | N=%b Z=%b",
                $time,
                dut.next_address,
                dut.mem_address,
                dut.data_RDM,
                dut.AC_out,
                dut.controler_inst.instruction_reg,
                dut.controler_inst.time_reg_,
                dut.result_ULA,
                dut.N,
                dut.Z
            );

        end

        $display("==================================");
        $display(" FIM DA SIMULACAO - NEANDER");
        $display("==================================");

        $finish;

    end

endmodule
