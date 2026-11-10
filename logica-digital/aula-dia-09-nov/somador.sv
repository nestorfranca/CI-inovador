module somador (
    input   wire            op,
    input   wire    [2:0]   A, B,
    output  reg     [3:0]   Q
);

always @(*) begin  
    if (op) begin
        Q = A + B;
    end else begin
        Q = A - B;
    end
end
    
endmodule