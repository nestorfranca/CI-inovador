module AC (
    input   logic           clk, rst,
    input   logic           carga_AC,
    input   logic   [7:0]   data_in_AC,
    output  logic   [7:0]   data_out_AC
);

    always_ff @(posedge clk ) begin : AC_module
        if (rst) begin
            data_out_AC <= 8'b0;             /*Reseta o valor de AC*/
        end else if (carga_AC) begin
            data_out_AC <= data_in_AC;          /*Carrega o resultado da ULA em AC*/
        end
    end
    
endmodule