module ula (
    input  logic [7:0] A,
    input  logic [7:0] B,
    input  logic [2:0] S,
    input  logic       M,
    output logic [7:0] F
);

    logic [3:0] opcode;

    assign opcode = {M, S};

    logic [8:0] result_c;

    always_comb begin : blockName
        
        case (opcode)
            // ARITIHMETIC OPERATIONS
            4'd0: begin
                result_c = A + B; // Addition
                F = result_c[7:0]; // Assign the lower 8 bits of the result to F
            end
            4'd1: begin
                result_c = A - B; // Subtraction      
                F = result_c[7:0]; // Assign the lower 8 bits of the result to F
            end
            4'd2: begin
                result_c = A * B; // Multiplication
                F = result_c[7:0]; // Assign the lower 8 bits of the result to F
            end
            4'd3: begin
                if (B == 0) begin
                    F = 8'd0; // Handle division by zero case
                end else begin
                    result_c = A / B; // Division
                    F = result_c[7:0]; // Assign the lower 8 bits of the result to F
                end
            end
            4'd4: F = A - 1; // Decrement A
            4'd5: F = B - 1;  // Decrement B
            4'd6: F = A + ~B; // A + NOT B
            4'd7: F = ~A + B; // NOT A + B

            // LOGICAL OPERATIONS
            4'd8: F = ~A; // NOT A
            4'd9: F = ~(A | B); // NOT (A OR B)
            4'd10: F = ~(A & B); // NOT (A AND B)
            4'd11: F = ~(A ^ B); // NOT (A XOR B)
            4'd12: F = A & B; // A AND B
            4'd13: F = A | B; // A OR B
            4'd14: F = A ^ B; // A XOR B
            4'd15: F = ~B; // NOT B

            default: F = 4'd0;
        endcase
    end

endmodule