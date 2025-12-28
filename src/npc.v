`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    23:31:23 10/30/2022 
// Design Name: 
// Module Name:    npc 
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
module npc(
	input [31:0] pc,
	input [31:0] instr,
	input [31:0] sign_imm,
	input [31:0] SrcA,
	input zero,
	input Branch,
	input Jump,
	input Jr,
	output [31:0] pc4,
	output [31:0] npc
    );

	assign pc4 = pc + 32'd4;
	
	assign npc = (Branch && zero) ? pc + 32'd4 + {sign_imm[29:0], 2'b00} :
					 (Jump)   ? {pc[31:28], instr[25:0], 2'b00} :
					 (Jr)     ? SrcA :
					 pc + 32'd4 ;


endmodule
