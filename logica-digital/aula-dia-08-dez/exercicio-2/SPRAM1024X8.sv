module SPRAM1024X8 (
    input logic clk,
    input logic reset,
    input logic w,
    input logic [15:0] d,
    inout logic [9:0] a,

    output logic [15:0] q
);
    
    logic [3:0] web;
    logic [15:0] q_out[4];
    logic [1:0] q_sel;

    always_comb begin
        web = 4'b1111; // por padrão não escreve
        if (w) begin
            web[a[9:8]] = 1'b0; // ativa escrita na RAM selecionada
        end
    end

    always_ff @( posedge clk ) begin 
        if (reset) begin
            q_sel <= 2'b00;
        end else begin
            q_sel <= a[9:8];
        end
    end

    assign q = q_out[q_sel];

    genvar i;
    generate
        for (i = 0; i < 4; i++) begin : ram_array
            SPRAM256X8 U1(	// lista de entradas/saídas			
                .Q(q_out[i][7:0]),		// RAM data output
                .D(d[7:0]),		// RAM data input bus
                .ADR(a[7:0]),	// RAM address bus
                .CLK(clk),	// RAM clock
                .ENB(reset),	// RAM enable
                .WEB(web[i]),	// RAM  write enable, 0-active
                .OEB(1'b0),	// RAM  output enable, 0-active
                .RTEST(),	// RAM reset test output
                .ramvdd(1'b1),	// RAM power
                .ramgnd(1'b0)
            );	// RAM ground

            SPRAM256X8 U2(	// lista de entradas/saídas			
                .Q(q_out[i][15:8]),		// RAM data output
                .D(d[15:8]),		// RAM data input bus
                .ADR(a[7:0]),	// RAM address bus
                .CLK(clk),	// RAM clock
                .ENB(reset),	// RAM enable
                .WEB(web[i]),	// RAM  write enable, 0-active
                .OEB(1'b0),	// RAM  output enable, 0-active
                .RTEST(),	// RAM reset test output
                .ramvdd(1'b1),	// RAM power
                .ramgnd(1'b0)
            );	// RAM ground
        end 
    endgenerate
endmodule