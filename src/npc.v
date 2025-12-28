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
module D_npc(
	input  req,
	input [31:0] F_pc,
	input [31:0] D_pc,
	input [31:0] instr,
	input [31:0] sign_imm,
	input [31:0] SrcA,
	input [31:0] EPC,
	input equal,
	input equal_0,
	input greater_0,
	input beq,
	input bne,
	input Jump,
	input Jr,
	input eret,
	output [31:0] npc  
    );
	
	
	assign npc = (req) ? 32'h0000_4180 :
	             (eret) ? EPC + 32'd4  :
					 (beq && equal) ? D_pc + 32'd4 + {sign_imm[29:0], 2'b00} :
					 (bne && !equal) ? D_pc + 32'd4 + {sign_imm[29:0], 2'b00} :
					 (Jump)   ? {D_pc[31:28], instr[25:0], 2'b00} :
					 (Jr)     ? SrcA :
					 F_pc + 32'd4 ;
	
	
endmodule
