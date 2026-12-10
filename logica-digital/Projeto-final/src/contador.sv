module contador (
    input  logic       clk,
    input  logic       reset,
    output logic [3:0] count
);

    always_ff @( posedge clk ) begin : block_count
        if (reset) begin
            count <= '0;
        end else begin
            count <= count + 4'd1;
        end
    end

endmodule