`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.09.2024 15:38:23
// Design Name: 
// Module Name: SQRT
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


module SQRT(
    input [31:0] num,  //declare input
    input sign_in,  
    input Clk, 
    input reset, 
    input en_sqrt, 
    
    output reg [31:0] sqrt_out = 0  
    );
reg [31:0] a; 
reg [15:0] q;
reg [17:0] left;
reg [17:0] right;
reg [17:0] r;
integer i; 

always @(posedge Clk) begin 
    if(en_sqrt) begin 
        if(reset) begin 
            sqrt_out <= 32'b0; 
        end
        else begin 
            a = num; 
            q = 0; 
            left = 0; 
            right = 0;
            r = 0;
            for(i=0;i<16;i=i+1) begin 
                right = {q,r[17],1'b1};
                left = {r[15:0],a[31:30]};
                a = {a[29:0],2'b00};    //left shift by 2 bits.
                if (r[17] == 1) //add if r is negative
                    r = left + right;
                else    //subtract if r is positive
                    r = left - right;
                q = {q[14:0],!r[17]};       
            end
            
            sqrt_out = {16'b0, q}; 
            
            if(sign_in) begin
                sqrt_out <= ~sqrt_out + 1'b1; 
            end
            else begin 
                sqrt_out <= sqrt_out; 
            end
        end
    end
end
endmodule