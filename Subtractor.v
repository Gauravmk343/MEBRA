`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.09.2024 23:45:59
// Design Name: 
// Module Name: Subtractor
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


module Subtractor(
    input [31:0] in_1,
    input [31:0] in_2, 
    
    output reg [31:0] sub_out = 0
    );
    
always @(in_1 or in_2) begin 
    sub_out <= (in_1 - in_2) >> 1 ; 
end
endmodule
