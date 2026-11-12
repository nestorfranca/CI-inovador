`timescale 1ns/1ps
`include "time_reg.sv"
`include "RDM.sv"
`include "REM.sv"
`include "AC.sv"
`include "pc.sv"
`include "memory.sv"
`include "ula.sv"
`include "controler.sv"
`include "top_level.sv"

module tb();

  reg  clk, rst;
  integer i, j, n, erros;
  reg     fim;
  reg [7:0] base;

  // Trajetória esperada: valores no INÍCIO de cada instrução (em T0)
  reg [7:0] exp_pc [0:13];
  reg [7:0] exp_ac [0:13];

  top_level dut(.clk(clk), .rst(rst));

  // Sinais internos do processador, para o terminal e para as ondas
  wire [7:0] pc_v  = dut.pc_inst.address_out_PC;
  wire [7:0] ac_v  = dut.AC_out;
  wire [7:0] T     = dut.controler_inst.time_reg_;
  wire [3:0] RI    = dut.controler_inst.instruction_reg;
  wire [7:0] RDM_v = dut.data_RDM;
  wire [7:0] REM_v = dut.mem_address;
  wire       N_v   = dut.ula_inst.N;
  wire       Z_v   = dut.ula_inst.Z;

  // Clock: período de 10 ns
  initial clk = 0;
  always #5 clk = ~clk;

  // ===== Programa e dados (o mesmo do program.hex) =====
  task carrega_programa;
    integer k;
    begin
      for (k = 0; k < 256; k = k + 1) dut.memory_inst.memory_array[k] = 8'h00;

      dut.memory_inst.memory_array[8'h00] = 8'h20; dut.memory_inst.memory_array[8'h01] = 8'h80; // LDA 80
      dut.memory_inst.memory_array[8'h02] = 8'h30; dut.memory_inst.memory_array[8'h03] = 8'h81; // ADD 81
      dut.memory_inst.memory_array[8'h04] = 8'h10; dut.memory_inst.memory_array[8'h05] = 8'h82; // STA 82
      dut.memory_inst.memory_array[8'h06] = 8'h60;                                              // NOT
      dut.memory_inst.memory_array[8'h07] = 8'h90; dut.memory_inst.memory_array[8'h08] = 8'h0B; // JN 0B
      dut.memory_inst.memory_array[8'h09] = 8'h20; dut.memory_inst.memory_array[8'h0A] = 8'h83; // LDA 83 (pulada)
      dut.memory_inst.memory_array[8'h0B] = 8'h50; dut.memory_inst.memory_array[8'h0C] = 8'h80; // AND 80
      dut.memory_inst.memory_array[8'h0D] = 8'h40; dut.memory_inst.memory_array[8'h0E] = 8'h81; // OR 81
      dut.memory_inst.memory_array[8'h0F] = 8'h10; dut.memory_inst.memory_array[8'h10] = 8'h84; // STA 84
      dut.memory_inst.memory_array[8'h11] = 8'h20; dut.memory_inst.memory_array[8'h12] = 8'h85; // LDA 85
      dut.memory_inst.memory_array[8'h13] = 8'hA0; dut.memory_inst.memory_array[8'h14] = 8'h17; // JZ 17
      dut.memory_inst.memory_array[8'h15] = 8'h20; dut.memory_inst.memory_array[8'h16] = 8'h80; // LDA 80 (pulada)
      dut.memory_inst.memory_array[8'h17] = 8'h90; dut.memory_inst.memory_array[8'h18] = 8'h1B; // JN 1B (não salta)
      dut.memory_inst.memory_array[8'h19] = 8'h80; dut.memory_inst.memory_array[8'h1A] = 8'h1D; // JMP 1D
      dut.memory_inst.memory_array[8'h1B] = 8'h20; dut.memory_inst.memory_array[8'h1C] = 8'h83; // LDA 83 (pulada)
      dut.memory_inst.memory_array[8'h1D] = 8'h00;                                              // NOP
      dut.memory_inst.memory_array[8'h1E] = 8'h80; dut.memory_inst.memory_array[8'h1F] = 8'h1E; // JMP 1E (loop = "parar")

      dut.memory_inst.memory_array[8'h80] = 8'h05;
      dut.memory_inst.memory_array[8'h81] = 8'h03;
      dut.memory_inst.memory_array[8'h83] = 8'hFF;   // armadilha: só aparece no AC se um salto falhar
      dut.memory_inst.memory_array[8'h85] = 8'h00;
    end
  endtask

  // ===== Passo a passo: uma linha por instrução, no início de T0 =====
  always @(negedge clk)
    if (rst === 1'b0 && T[0] === 1'b1 && !fim) begin
      if (n < 14) begin
        if (pc_v !== exp_pc[n] || ac_v !== exp_ac[n]) begin
          $display("%t | PC=%h AC=%h N=%b Z=%b | esp: PC=%h AC=%h | FALHOU",
                   $time, pc_v, ac_v, N_v, Z_v, exp_pc[n], exp_ac[n]);
          erros = erros + 1;
        end else
          $display("%t | PC=%h AC=%h N=%b Z=%b | PASSOU",
                   $time, pc_v, ac_v, N_v, Z_v);
      end
      n = n + 1;
      if (pc_v === 8'h1E) fim = 1;          // chegou ao loop final
    end

  // ===== Roteiro principal =====
  initial begin
    $timeformat(-9, 0, " ns", 8);           // %t em ns
    $dumpfile("neander.vcd");
    $dumpvars(0, tb);

    erros = 0; n = 0; fim = 0;

    exp_pc[0]  = 8'h00; exp_ac[0]  = 8'h00;
    exp_pc[1]  = 8'h02; exp_ac[1]  = 8'h05;
    exp_pc[2]  = 8'h04; exp_ac[2]  = 8'h08;
    exp_pc[3]  = 8'h06; exp_ac[3]  = 8'h08;
    exp_pc[4]  = 8'h07; exp_ac[4]  = 8'hF7;
    exp_pc[5]  = 8'h0B; exp_ac[5]  = 8'hF7;
    exp_pc[6]  = 8'h0D; exp_ac[6]  = 8'h05;
    exp_pc[7]  = 8'h0F; exp_ac[7]  = 8'h07;
    exp_pc[8]  = 8'h11; exp_ac[8]  = 8'h07;
    exp_pc[9]  = 8'h13; exp_ac[9]  = 8'h00;
    exp_pc[10] = 8'h17; exp_ac[10] = 8'h00;
    exp_pc[11] = 8'h19; exp_ac[11] = 8'h00;
    exp_pc[12] = 8'h1D; exp_ac[12] = 8'h00;
    exp_pc[13] = 8'h1E; exp_ac[13] = 8'h00;

    rst = 1;
    #1 carrega_programa;                    // depois do initial da memória (t = 0)
    repeat (2) @(posedge clk);
    #2 rst = 0;                             // solta o reset ENTRE bordas (sem corrida com o monitor)

    $display("   t    | início da instrução (estado antes de executar)");
    $display("--------+-------------------------------------------------------");

    wait (fim);
    repeat (20) @(posedge clk);             // deixa o loop rodar: o estado deve ficar estável
    @(negedge clk);

    // ===== Verificação final =====
    $display("");
    $display("===== VERIFICACAO FINAL =====");
    if (ac_v !== 8'h00) begin $display("FALHOU: AC = %h (esperado 00)", ac_v); erros = erros + 1; end
    else $display("PASSOU: AC = %h", ac_v);

    if (Z_v !== 1'b1) begin $display("FALHOU: Z = %b (esperado 1)", Z_v); erros = erros + 1; end
    else $display("PASSOU: Z = %b", Z_v);

    if (N_v !== 1'b0) begin $display("FALHOU: N = %b (esperado 0)", N_v); erros = erros + 1; end
    else $display("PASSOU: N = %b", N_v);

    if (dut.memory_inst.memory_array[8'h82] !== 8'h08) begin
      $display("FALHOU: mem[82] = %h (esperado 08)", dut.memory_inst.memory_array[8'h82]); erros = erros + 1;
    end else $display("PASSOU: mem[82] = %h", dut.memory_inst.memory_array[8'h82]);

    if (dut.memory_inst.memory_array[8'h84] !== 8'h07) begin
      $display("FALHOU: mem[84] = %h (esperado 07)", dut.memory_inst.memory_array[8'h84]); erros = erros + 1;
    end else $display("PASSOU: mem[84] = %h", dut.memory_inst.memory_array[8'h84]);

    // ===== Dump da memória =====
    $display("");
    $display("===== MEMORIA (hex) =====");
    $display("     00 01 02 03 04 05 06 07 08 09 0a 0b 0c 0d 0e 0f");
    for (i = 0; i < 16; i = i + 1) begin
      base = i * 16;
      $write("%h:  ", base);
      for (j = 0; j < 16; j = j + 1)
        $write("%h ", dut.memory_inst.memory_array[i*16 + j]);
      $write("\n");
    end
    $writememh("saida.hex", dut.memory_inst.memory_array);

    $display("");
    if (erros == 0) $display("Todos os testes PASSARAM");
    else            $display("%0d teste(s) FALHARAM", erros);

    $finish;
  end

  // Proteção contra travamento
  initial begin
    #50000;
    $display("TIMEOUT: o programa nunca chegou ao loop final (PC=%h, T=%b, RI=%h)", pc_v, T, RI);
    $finish;
  end

endmodule