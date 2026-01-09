`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.09.2024 16:00:48
// Design Name: 
// Module Name: Modulus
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


module Modulus(
    input [31:0] in, 
    
    output reg [31:0] modulus_out = 0, 
    output reg sign_out = 0
    );
    
always @(in) begin 
    sign_out <= in[31]; 
    if(in[31]) begin 
        modulus_out <= (~in) + 1'b1; // 2's complement
    end
    else begin
        modulus_out <= in; 
    end
end
endmodule
