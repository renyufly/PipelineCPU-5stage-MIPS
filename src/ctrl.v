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
`include "constant.v"

module ctrl(
	input [31:0] instr,
	// 用于CMP模块的beq判断
	input D_equal,
	input D_equal_0,
	input D_greater_0,
	
	// Decode Control
	output D_Extop,
	output D_RegDst,
	output D_Branch,
	output D_Jump,
	output D_Jr,
	// Execute Control
	output [2:0] E_ALUctrl,
	output E_ALUSrc,
	// Memory Control
	output M_MemWrite,
	output [1:0] M_Lctrl,            // lb/lh/sb/sh的控制信号
	// WriteBack Control
	output W_RegWrite,
	output W_Jalsave,
	output W_MemtoReg,
	// hazard——forward
	output [4:0] fwdst_addr,
	output [3:0] FW_Dsrc,
	/* stall    */
	output [3:0] D_Tuse_rs,      // Tuse只在D阶段产生【在D段阻塞】
	output [3:0] D_Tuse_rt,
	output [3:0] E_Tnew,
	output [3:0] M_Tnew        // W_Tnew始终为0
    );	
	wire [5:0] op, func;
	assign op = instr[31:26];
	assign func = instr[5:0];
	
	wire add, sub, ori, lw, lb, lh, sw, sb, sh, beq, lui, jal, jr, j, nop;
		
	// instructions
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
	
	// Control signals  //
	assign D_Branch = beq;
	
	assign D_RegDst = add || sub;
	
	assign D_Extop = lw || sw || beq || lb || lh || sb || sh;
	
	assign D_Jump = jal || j;
	
	assign D_Jr = jr;
	
	assign E_ALUctrl = (add || lw || sw || lb || lh || sb || sh) ? 3'b000 :
						  (sub || beq)      ? 3'b001 :
						  (ori)             ? 3'b011 :
						  (lui)             ? 3'b100 :
						  3'b101 ;

	assign E_ALUSrc = ori || lw || sw || lui || lb || lh || sb || sh;
	
	assign M_MemWrite = sw || sb || sh;
	
	assign M_Lctrl = (lw || sw) ? 2'b00 :
						  (lb || sb) ? 2'b01 :
						  (lh || sh) ? 2'b10 :
						  2'b0 ;
	
	assign W_RegWrite = add || sub || ori || lw || lui || jal || lb || lh;
	
	assign W_Jalsave = jal;
	
	assign W_MemtoReg = lw || lb || lh;
	
	// hazard signals  //            
	// 只有对后面有影响的指令才会作为fwdst
	assign fwdst_addr = (add || sub ) ? instr[15:11] :
							  (ori || lw || lui || lb || lh) ? instr[20:16] :
							  (jal) ? 5'd31 :
							  5'b0;
	
	assign FW_Dsrc = (add || sub || ori || lui) ? `ALUret :           // M
	                // () ? `sign_imm :   // E
						  (jal) ? `pc8 :
						  (lw || lb || lh) ? `DMout :             // W
						  4'd0;
	
   /*  stall —— Tuse、Tnew      */
	assign D_Tuse_rs = (beq || jr) ? 4'd0 :
						  (add || sub || ori || lw || sw || lb || lh || sb || sh) ? 4'd1 :
						  4'd3;                     // 用不着的就是周期为3
	
	assign D_Tuse_rt = (beq) ? 4'd0 :
						  (add || sub) ? 4'd1 :
						  (sw || sb || sh) ? 4'd2 :
						  4'd3;
						  
	assign E_Tnew = (add || sub || ori || lui) ? 4'd1 :
						 (lw || lb || lh) ? 4'd2 :
						 4'd0;

	assign M_Tnew = (lw || lb || lh) ? 4'd1 :
						 4'd0;


	
	

endmodule
