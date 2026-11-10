module arbitro (
    input   wire    [3:0]   req,
    output  reg     [3:0]   grant,
    output  reg     [1:0]   grant_num,
    output  wire            available  
);

    always @(*) begin
        if (req[3]) begin
            grant = 4'd8;
            grant_num = 2'd3;
        end else if (req[2]) begin
            grant = 4'd4;
            grant_num = 2'd2;
        end else if (req[1]) begin
            grant = 4'd2;
            grant_num = 2'd1;
        end else if (req[0]) begin
            grant = 4'd1;
            grant_num = 2'd0;
        end else begin
            grant = 4'b0;
            grant_num = 2'bx;
        end
    end

    assign available = (req) ? 1'b0 : 1'b1;
    
endmodule