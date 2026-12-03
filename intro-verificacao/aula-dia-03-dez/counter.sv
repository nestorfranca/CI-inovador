module counter (
    input logic clk, rstn,
    output logic [3:0] out
);
    always_ff @( negedge clk ) begin : block_counter
        if (!rstn) begin
            out <= 4'd0;
        end else begin
            out <= out + 4'd1;
        end
    end
endmodule