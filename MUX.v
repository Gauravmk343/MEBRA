`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.09.2024 16:15:51
// Design Name: 
// Module Name: MUX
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


module MUX(
    input [31:0] in_0, 
    input [31:0] in_1, 
    input sel, 
    
    output reg [31:0] mux_out = 0
    );
    
always @(in_1 or in_0 or sel) begin 
    if(sel) mux_out <= in_1;
    else    mux_out <= in_0; 
end
endmodule
