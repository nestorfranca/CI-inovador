`timescale 1ns/10ps

module tb ();
    
    reg  [2:0]  A, B;
    reg         op;
    wire [3:0]  Q;

    somador dut (.A(A), .B(B), .Q(Q), .op(op));

    
    initial begin
        A = 3'b1;
        B = 3'b1;
        op = 1'b0;
        #40ns;
        $finish();
    end

    always begin :estimulo_A
        #5ns;
        A = A + 1'b1;
    end

    always begin :estimulo_B
        #10ns;
        B = B + 1'b1;
    end

    always begin :estimulo_op
        #20ns;
        A = 2'b0;
        B = 2'b0;
        op = op + 1'b1;
    end

    initial
        $monitor("%4t ns | op=%b | A=%0d | B=%0d | Q=%0d", $time, op, A, B, Q);

endmodule