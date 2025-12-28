`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    20:10:08 10/30/2022 
// Design Name: 
// Module Name:    mux 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module mux2_32(
    input [31:0] in1,
    input [31:0] in2,
    input op,
    output [31:0] out
    );
	 assign out = (op) ? in2 : in1;
endmodule

module mux2_5(
	input [4:0] in1,
	input [4:0] in2,
	input op,
	output [4:0] out
	);
	assign out = (op) ? in2 : in1;
endmodule 

module mux4_32(
	input [31:0] in1,
	input [31:0] in2,
	input [31:0] in3,
	input [31:0] in4,
	input [1:0] op,
	output [31:0] out
	);
	assign out = (op == 2'b00) ? in1 : 
					 (op == 2'b01) ? in2 :
					 (op == 2'b10) ? in3 :
					 in4 ;
endmodule	