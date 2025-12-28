`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    00:05:19 10/31/2022 
// Design Name: 
// Module Name:    splitter 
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
module splitter(
	input [31:0] instr,
	output [5:0] op,
	output [5:0] func,
	output [4:0] rs,
	output [4:0] rt,
	output [4:0] rd,
	output [4:0] shamt,
	output [15:0] imm
    );

	assign op = instr[31:26];
	
	assign func = instr[5:0];
	
	assign rs = instr[25:21];
	
	assign rt = instr[20:16];
	
	assign rd = instr[15:11];
	
	assign shamt = instr[10:6];
	
	assign imm = instr[15:0];



endmodule
