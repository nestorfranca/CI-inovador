`timescale 1ns/1ps

module tb_counter_assertion ();

    logic       clk  = 0;
    logic       rstn;      // começa em reset
    logic [3:0] out;

    counter dut (.clk(clk), .rstn(rstn), .out(out));

    int viol [1:7];
    initial foreach (viol[i]) viol[i] = 0;

    always #5 clk = ~clk;      // período de 10 ns

    initial begin

        rstn = 1'b0;

        repeat (2) @(posedge clk);
        @(negedge clk);
        rstn = 1;
        repeat (18) @(posedge clk);
        @(negedge clk);
        rstn = 0;
        repeat (2) @(posedge clk);
        @(negedge clk);
        rstn = 1;
        repeat (3) @(posedge clk);
        @(posedge clk);


        $display("--------------------------------");
        $display("RELATORIO DE ASSERTIONS");
        for (int i = 1; i <= 7; i++)
            $display("AS0%0d: %s (%0d violacoes)", i,
                     (viol[i] == 0) ? "OK" : "VIOLADA", viol[i]);
        $display("--------------------------------");

        $finish;
    end

// =================== AS01 ======================

    property p_reset;
        @(posedge clk) (!rstn) |=> (out == 4'd0);
    endproperty

    assert property (p_reset)
        else begin 
            viol[1]++; 
            $error("AS01: Erro no reset"); 
        end
// =================== AS02 ======================

    property p_incremento;
        @(posedge clk) rstn |=> (out == ($past(out) + 4'd1));
    endproperty

    assert property (p_incremento)
        else begin 
            viol[2]++; 
            $error("AS02: Erro no incremento"); 
        end

// =================== AS03 ======================

    property p_ciclo_completo;
        @(posedge clk) (rstn && (out == 4'd15)) |=> (out == 4'd0);
    endproperty

    assert property (p_ciclo_completo)
        else begin 
            viol[3]++; 
            $error("AS03: Erro no reinicio apos 15"); 
        end

// =================== AS04 ======================

    property p_reset_consecutivo;
        @(posedge clk) !rstn |=> (!rstn |-> (out == 4'd0));
    endproperty

    assert property (p_reset_consecutivo)
        else begin 
            viol[4]++; 
            $error("AS04: Erro no reset consecutivo"); 
        end

// =================== AS05 ======================

    property p_reset_desativado;
        @(posedge clk) (rstn && (out == 4'd0)) |=> (out == 4'd1);
    endproperty

    assert property (p_reset_desativado)
        else begin 
            viol[5]++; 
            $error("AS05: Erro ao sair do reset"); 
        end

// =================== AS06 ======================

    property p_reset_proximo;
        @(posedge clk) (!rstn && (out != 4'd0))|=> (out == 4'd0);
    endproperty

    assert property (p_reset_proximo)
        else begin 
            viol[6]++; 
            $error("AS06: Erro no reset com out != 0"); 
        end

// =================== AS07 ======================

    property p_inicializacao;
        @(posedge clk) !rstn |=> !$isunknown(out);
    endproperty

    assert property (p_inicializacao)
        else begin 
            viol[7]++; 
            $error("AS07: out com X ou Z"); 
        end

endmodule