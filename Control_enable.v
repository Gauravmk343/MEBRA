`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.09.2024 18:30:29
// Design Name: 
// Module Name: Control_enable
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


module Control_block #(
    parameter Nc = 4)(
    input Clk, 
    input reset, 
    
    output reg enable_R2 = 1, 
    output reg enable_signal_algo = 1,
    output reg hold_R4 = 0,
    output reg enable_signal_R4 = 0, 
    output reg enable_signal_R5 = 0
);

reg [$clog2(Nc)+1:0] count = 0;
reg zero_check = 0;

always @(posedge Clk) begin 
    if(reset) begin 
        count <= 0; 
        enable_signal_algo <= 1; 
        enable_signal_R4 <= 0; 
        enable_signal_R5 <= 0;
        enable_R2 <= 1; 
    end
    else begin 
        if (count == Nc-1) begin 
            enable_signal_R4 = 1; 
            enable_R2 <= 0; 
            count <= count +1;
        end
        else if(count == Nc) begin 
            enable_signal_R5 <= 1;
            hold_R4 <= 1;
            enable_signal_algo <= 1;
            enable_R2 <= 1;
            count <= 0;
        end
        else begin 
            enable_signal_algo <= 1; 
            enable_signal_R5 <= 0;
            enable_signal_R4 <= 0;
            enable_R2 <= 1; 
            hold_R4 <= 0;
            count <= count +1; 
        end
    end
    
end 
endmodule
