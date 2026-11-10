`timescale 1ns/1ps

module testbench();
  reg  [7:0] A, B;
  reg  [2:0] opcode;
  wire [7:0] result;
  wire       carry, zero;

  reg  [8:0] tmp;
  reg  [7:0] exp_res;
  reg        exp_carry, exp_zero;
  reg        verbose;
  reg  [7:0] va [0:3];
  reg  [7:0] vb [0:3];
  integer    i, k, ia, ib, io;
  integer    erros;

  parameter period = 1;

  // Instância do circuito sob teste
  lab_final dut(.A(A), .B(B), .opcode(opcode),
                .result(result), .zero(zero), .carry(carry));

  // Aplica uma entrada, espera e compara com o modelo de referência
  task aplica(input [7:0] a_, input [7:0] b_, input [2:0] op);
    begin
      A = a_; B = b_; opcode = op;
      #period;

      // Modelo de referência (9 bits: bit 8 = carry)
      case (op)
        3'b000 : tmp = {1'b0, a_} + {1'b0, b_};
        3'b001 : tmp = {1'b0, a_} - {1'b0, b_};
        3'b010 : tmp = {1'b0, a_ & b_};
        3'b011 : tmp = {1'b0, a_ | b_};
        3'b100 : tmp = {1'b0, a_ ^ b_};
        3'b101 : tmp = {1'b0, ~a_};
        3'b110 : tmp = {a_, 1'b0};
        3'b111 : tmp = {1'b0, a_};
      endcase
      exp_res   = tmp[7:0];
      exp_carry = tmp[8];
      exp_zero  = (tmp[7:0] == 8'b0);

      // !== detecta também x/z
      if ((result !== exp_res) || (carry !== exp_carry) || (zero !== exp_zero)) begin
        erros = erros + 1;
        if (erros <= 10)
          $display(" %b | %h | %h | res=%h c=%b z=%b | esp: res=%h c=%b z=%b | FALHOU",
                   op, a_, b_, result, carry, zero, exp_res, exp_carry, exp_zero);
      end else if (verbose)
        $display(" %b | %h | %h | res=%h c=%b z=%b | PASSOU",
                 op, a_, b_, result, carry, zero);
    end
  endtask

  initial begin
    $dumpfile("alu.vcd");
    $dumpvars;
    erros   = 0;
    verbose = 1;

    // Pares de teste: escolhidos para exercitar carry, borrow e zero
    va[0] = 8'h0F; vb[0] = 8'h01;   // caso comum
    va[1] = 8'h01; vb[1] = 8'h0F;   // A < B (borrow no SUB)
    va[2] = 8'hFF; vb[2] = 8'h01;   // overflow no ADD, A[7]=1 no shift
    va[3] = 8'h05; vb[3] = 8'h05;   // A == B (zero no SUB e no XOR)

    $display("op  | A  | B  | resultado                  | conferencia");
    $display("----+----+----+----------------------------+------------");

    // Parte 1: testes dirigidos (aparecem na onda)
    for (i = 0; i < 8; i = i + 1)
      for (k = 0; k < 4; k = k + 1)
        aplica(va[k], vb[k], i);

    // Parte 2: varredura completa, sem onda e sem imprimir os que passam
    $dumpoff;
    verbose = 0;
    for (io = 0; io < 8; io = io + 1)
      for (ia = 0; ia < 256; ia = ia + 1)
        for (ib = 0; ib < 256; ib = ib + 1)
          aplica(ia, ib, io);

    if (erros == 0) $display("Todos os testes PASSARAM (dirigidos + varredura completa)");
    else            $display("%0d teste(s) FALHARAM", erros);

    $finish;
  end
endmodule