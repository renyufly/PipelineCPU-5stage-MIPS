`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    20:10:42 10/30/2022 
// Design Name: 
// Module Name:    alu 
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
module alu(
	input [31:0] SrcA,
	input [31:0] SrcB,
	input [2:0] ALUctrl,
	output [31:0] ALUret,
	output zero
    );
                                              // assign «≤¢––
	assign ALUret = (ALUctrl == 3'b000) ? (SrcA + SrcB) :
						 (ALUctrl == 3'b001) ? (SrcA - SrcB) :
						 (ALUctrl == 3'b010) ? (SrcA & SrcB) :
						 (ALUctrl == 3'b011) ? (SrcA | SrcB) :
						 (ALUctrl == 3'b100) ? (SrcB << 16) :
						 32'b0 ;

	assign zero = (ALUret == 32'b0) ? 1'b1 : 1'b0;

endmodule
