`timescale 1ns / 1ps

`define MEM dut.memory_inst.bram_inst.inst.native_mem_module.blk_mem_gen_v8_4_13_inst.memory

module tb_top_level;

    logic clk, rst;
    logic led;

    top_level dut (.clk(clk), .rst_n(rst), .led(led));

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    task automatic print_mem;
        $display("");
        $display("===== MEMORIA (hex) =====");
        $display("     00 01 02 03 04 05 06 07 08 09 0a 0b 0c 0d 0e 0f");
        for (int i = 0; i < 16; i++) begin
            $write("%02h:  ", i * 16);
            for (int j = 0; j < 16; j++)
                $write("%h ", `MEM[i*16 + j]);
            $write("\n");
        end
    endtask

    // Passo a passo: uma linha por instrução, no início de T0
    always @(negedge clk)
        if (rst === 1'b1 && dut.controler_inst.time_reg_[0] === 1'b1)
            $display("%t | PC=%h AC=%h N=%b Z=%b", $time,
                     dut.pc_inst.address_out_PC, dut.AC_out,
                     dut.ula_inst.N, dut.ula_inst.Z);
    always @(led)
        $display("%t | led = %b", $time, led);

    initial begin
        $timeformat(-9, 0, " ns", 8);

        rst = 0;                         // reset ativo em baixo
        repeat (3) @(posedge clk);
        #2 rst = 1;

        // fim do programa: HLT chegou em T3 (o anel de tempo trava)
        wait (dut.controler_inst.HLT === 1'b1 && dut.controler_inst.time_reg_[3] === 1'b1);
        repeat (2) @(posedge clk);

        print_mem;
        $finish;
    end

    // Segurança: se o HLT nunca aparecer, encerra e mostra a memória mesmo assim
    initial begin
        #2000;
        $display("TIMEOUT: HLT nao encontrado");
        print_mem;
        $finish;
    end

endmodule