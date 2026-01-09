`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.09.2024 22:54:55
// Design Name: 
// Module Name: TOP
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


module TOP(
    input [31:0] signal_in, 
    input Clk,
    input reset, 
    input q_f, 
    
    output [31:0] signal_out
    );
    
//Wire from Modulus block 
wire [31:0] modulus_to_mux_1_to_sqrt_modulus_out; 
wire [31:0] modulus_to_sqrt_sign_out; 

//Wires from MUX_1
wire [31:0] Mux_1_to_adder_1_mux_out; 

//Wire from SQRT
wire [31:0] SQRT_to_adder_2_sqrt_out;  

//Wire from adder 1 
wire [31:0] adder_to_R2_adder_out; 

//Wire from R2
wire [31:0] R2_to_adder_1_to_R4_reg_out; 

// Wire from adder_2
wire [31:0] adder_to_R3_adder_out; 

//wire from R4
wire [31:0] R4_to_subtractor_to_MUX_2_reg_out; 

//Wire from R3
wire [31:0] R3_to_adder_2_to_R5_reg_out; 

//wire from R5
wire [31:0] R5_to_muliplier_to_multiplier_reg_out; 

//Wire from multiplier
wire [31:0] mulitplier_to_subtractor_multiplier_out; 

//Wire from Subtractor
wire [31:0] subtractor_to_MUX_2_sub_out; 

// Wire forom Control enbable
wire Control_enable_to_R2_enable_R2;
wire Control_enable_to_R1_SQRT_enable_signal_algo;
wire Control_enable_to_R4_hold_R4; 
wire Control_enable_to_R4_enable_signal_R4;
wire Control_enable_to_R5_enable_signal_R5; 

Modulus modulus_block(
    signal_in, 
    modulus_to_mux_1_to_sqrt_modulus_out, 
    modulus_to_sqrt_sign_out
);

SQRT sqrt_block(
    modulus_to_mux_1_to_sqrt_modulus_out, 
    modulus_to_sqrt_sign_out, 
    Clk,
    reset, 
    Control_enable_to_R1_SQRT_enable_signal_algo,
    SQRT_to_adder_2_sqrt_out 
);

MUX Mux_1(
    modulus_to_mux_1_to_sqrt_modulus_out, 
    signal_in, 
    q_f, 
    Mux_1_to_adder_1_mux_out
);

Register R2(
    adder_to_R2_adder_out, 
    Clk, 
    reset, 
    Control_enable_to_R2_enable_R2,
    0,
    R2_to_adder_1_to_R4_reg_out
);

Adder Adder_1(
    Mux_1_to_adder_1_mux_out, 
    R2_to_adder_1_to_R4_reg_out, 
    adder_to_R2_adder_out
);

Register R4(
    R2_to_adder_1_to_R4_reg_out, 
    Clk, 
    reset, 
    Control_enable_to_R4_enable_signal_R4,
    Control_enable_to_R4_hold_R4, 
    R4_to_subtractor_to_MUX_2_reg_out
);

Adder Adder_2(
    SQRT_to_adder_2_sqrt_out, 
    R3_to_adder_2_to_R5_reg_out, 
    adder_to_R3_adder_out
);

Register R3(
    adder_to_R3_adder_out, 
    Clk, 
    reset,
    Control_enable_to_R1_SQRT_enable_signal_algo,
    0, 
    R3_to_adder_2_to_R5_reg_out
);

Register R5(
    R3_to_adder_2_to_R5_reg_out,
    Clk, 
    reset, 
    Control_enable_to_R5_enable_signal_R5,
    0, 
    R5_to_muliplier_to_multiplier_reg_out
);

Multiply Multiplier_2(
    R5_to_muliplier_to_multiplier_reg_out, 
    R5_to_muliplier_to_multiplier_reg_out, 
    mulitplier_to_subtractor_multiplier_out
);

Subtractor Suctractor_block(
    mulitplier_to_subtractor_multiplier_out, 
    R4_to_subtractor_to_MUX_2_reg_out, 
    subtractor_to_MUX_2_sub_out
);

MUX Mux_2(
    R4_to_subtractor_to_MUX_2_reg_out, 
    subtractor_to_MUX_2_sub_out,
    q_f, 
    signal_out
);

Control_block CONTROL(
    Clk, 
    reset, 
    Control_enable_to_R2_enable_R2, 
    Control_enable_to_R1_SQRT_enable_signal_algo,
    Control_enable_to_R4_hold_R4,                
    Control_enable_to_R4_enable_signal_R4,       
    Control_enable_to_R5_enable_signal_R5       
);
endmodule
