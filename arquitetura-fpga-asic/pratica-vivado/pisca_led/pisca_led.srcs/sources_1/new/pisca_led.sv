`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/09/2026 02:06:19 PM
// Design Name: 
// Module Name: pisca_led
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module pisca_led (
input logic clk,
output logic led
);
// 100 MHz x 0,5 s = 50.000.000 ciclos
localparam int unsigned LIMITE = 50_000_000;
logic [25:0] contador = 26'd0;
logic estado = 1'b0;
assign led = estado;
always_ff @(posedge clk) begin
if (contador == LIMITE - 1) begin
contador <= 26'd0;
estado <= ~estado;
end else begin
contador <= contador + 1'b1;
end
end
endmodule
