`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.09.2024 23:27:08
// Design Name: 
// Module Name: TOP_tb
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


module TOP_tb();

reg [31:0] signal_in;   
reg Clk;                
reg reset;              
reg q_f;                
                    
wire [31:0] signal_out;

TOP top_uut(
    signal_in, 
    Clk, 
    reset, 
    q_f, 
    signal_out
);   

initial begin 
    Clk <= 0;
    forever begin
        #20 Clk <= ~ Clk;
    end
end

initial begin 
    reset <= 1'b1; 
    #50
    reset <= 1'b0; 
    q_f <= 1;
    signal_in <= 32'h00000009;
    #40 
    signal_in <= 32'h00000010;
    #40
    signal_in <= 32'h00000100;
    #70 $finish;
end
endmodule
