`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.09.2024 15:16:53
// Design Name: 
// Module Name: Multiply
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


module Multiply(
    input [31:0] in_1,
    input [31:0] in_2, 
    
    output reg [31:0] multiply_out = 0    
    );
    
always @(in_1 or in_2) begin 
    multiply_out <= in_1 * in_2; 
end
endmodule
