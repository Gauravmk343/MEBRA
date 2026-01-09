`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.09.2024 16:21:46
// Design Name: 
// Module Name: Register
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


module Register(
    input [31:0] in,
    input Clk, 
    input reset, 
    input en_reg, 
    input hold,
    
    output reg [31:0] reg_out = 0
    );
    
always @(posedge Clk) begin
    if(reset) begin 
        reg_out <= 32'b0;
    end 
    else begin
        if(en_reg) begin 
            if (hold) begin 
                reg_out <= reg_out;
            end
            else begin 
                reg_out <= in;
            end
        end
        else begin 
            reg_out <= 32'b0;
        end
    end
end
endmodule
