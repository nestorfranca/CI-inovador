module ula(
    input   wire    [7:0]   A, B,
    input   wire    [2:0]   opcode,
    output  reg     [7:0]   result,
    output  reg             carry,
    output  wire            zero
);

    always @(*) begin
        result = 8'b0;
        carry  = 1'b0;

        case (opcode)
            3'b000 : {carry,result} = A + B;
            3'b001 : {carry,result} = A - B;
            3'b010 : result         = A & B;
            3'b011 : result         = A | B;
            3'b100 : result         = A ^ B;
            3'b101 : result         = ~A;
            3'b110 : {carry,result} = {A,1'b0};
            3'b111 : result         = A;
            default: begin
                        carry = 8'b0;
                        result  = 8'b0;
                    end
        endcase
    end

    assign zero   = (result == 8'b0);

endmodule