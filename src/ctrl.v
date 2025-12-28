`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    20:09:38 10/30/2022 
// Design Name: 
// Module Name:    ctrl 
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
module ctrl(
	input [5:0] op,
	input [5:0] func,
	output MemtoReg,
	output MemWrite,
	output Branch,
	output [2:0] ALUctrl,
	output ALUSrc,
	output RegDst,
	output RegWrite,
	output Extop,
	output Jump,
	output Jalsave,
	output Jr,
	output [1:0] Lctrl
    );
	
	wire add, sub, ori, lw, lb, lh, sw, sb, sh, beq, lui, jal, jr, j, nop;
	
	assign add = (op == 6'b000000) & (func == 6'b100000);       //根据op、func判断哪条指令生效。
	
	assign sub = (op == 6'b000000) & (func == 6'b100010);
	
	assign ori = (op == 6'b001101);
	
	assign lw  = (op == 6'b100011);
	
	assign lb  = (op == 6'b100000);
	
	assign lh  = (op == 6'b100001);
	
	assign sw  = (op == 6'b101011);
	
	assign sb  = (op == 6'b101000);
	
	assign sh  = (op == 6'b101001);
	
	assign beq = (op == 6'b000100);
	
	assign lui = (op == 6'b001111);
	
	assign jal = (op == 6'b000011);
	
	assign jr  = (op == 6'b000000) & (func == 6'b001000);
	
	assign j   = (op == 6'b000010);

	assign nop = (op == 6'b000000) & (func == 6'b000000);
	
	
	assign MemtoReg = lw || lb || lh;
	
	assign MemWrite = sw || sb || sh;
	
	assign Branch = beq;
	
	assign ALUctrl = (add || lw || sw || lb || lh || sb || sh) ? 3'b000 :
						  (sub || beq)      ? 3'b001 :
						  (ori)             ? 3'b011 :
						  (lui)             ? 3'b100 :
						  3'b101 ;

	assign ALUSrc = ori || lw || sw || lui || lb || lh || sb || sh;
	
	assign RegDst = add || sub;
	
	assign RegWrite = add || sub || ori || lw || lui || jal || lb || lh;

	assign Extop = lw || sw || beq || lb || lh || sb || sh;
	
	assign Jump = jal || j;
	
	assign Jalsave = jal;
	
	assign Jr = jr;
	
	assign Lctrl = (lw || sw) ? 2'b00 :
						(lb || sb) ? 2'b01 :
						(lh || sh) ? 2'b10 :
						2'b0 ;
	

endmodule
