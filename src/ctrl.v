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
	output D_beq,
	output D_bne,
	output D_Jump,
	output D_Jr,
	output D_md,                //
	output D_mf,
	output D_mt,
   output D_excRI,
   output D_excSyscall,
   output D_eret,	
	output D_delay,
	// Execute Control
	output [2:0] E_ALUctrl,
	output E_ALUSrc,
	output [3:0] E_type,
	output E_overflowAri,
	output E_overflowDM,
	output E_mtc0,
	// Memory Control
	output M_MemWrite,
	output [1:0] M_Lctrl,            // lb/lh/sb/sh的控制信号
	output M_load,
	output M_store,
	output M_mtc0,
	output M_eret,
	output M_mfc0,
	// WriteBack Control
	output W_RegWrite,
	output W_Jalsave,
	output W_MemtoReg,
	output W_mf,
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
	wire [4:0] rs;
	assign op = instr[31:26];
	assign func = instr[5:0];
	assign rs = instr[25:21];
	
	wire add, sub, ori, lw, lb, lh, sw, sb, sh, beq, lui, jal, jr, j, nop;
	wire andr, orr, slt, sltu, addi, andi, bne;
	wire mult, multu, div, divu, mfhi, mflo, mthi, mtlo;
	wire cal_r, cal_i, branch, md, mf, mt;
	wire mfc0, mtc0, eret, syscall;
	// instructions
	// cal_r
	assign add = (op == 6'b000000) & (func == 6'b100000);       //根据op、func判断哪条指令生效。
	
	assign sub = (op == 6'b000000) & (func == 6'b100010);
	
	assign andr = (op == 6'b000000) & (func == 6'b100100);     // and是关键词
	
	assign orr = (op == 6'b000000) & (func == 6'b100101);
	
	assign slt = (op == 6'b000000) & (func == 6'b101010);
	
	assign sltu = (op == 6'b000000) & (func == 6'b101011);
	
	assign cal_r = add | sub | andr | orr | slt | sltu;
	// cal_i
	assign ori = (op == 6'b001101);
	
	assign lui = (op == 6'b001111);
	
	assign addi = (op == 6'b001000);
	
	assign andi = (op == 6'b001100);
	
	assign cal_i = ori | lui | addi | andi;
	// md 乘除
	assign mult = (op == 6'b000000) & (func == 6'b011000);
	
	assign multu = (op == 6'b000000) & (func == 6'b011001);
	
	assign div = (op == 6'b000000) & (func == 6'b011010);
	
	assign divu = (op == 6'b000000) & (func == 6'b011011);
	
	assign md = mult | multu | div | divu;	
	// mf
	assign mfhi = (op == 6'b000000) & (func == 6'b010000);
	
	assign mflo = (op == 6'b000000) & (func == 6'b010010);
	
	assign mf = mfhi | mflo;
	//mt
	assign mthi = (op == 6'b000000) & (func == 6'b010001);
	
	assign mtlo = (op == 6'b000000) & (func == 6'b010011);
	
	assign mt = mthi | mtlo;
	// load & store
	assign lw  = (op == 6'b100011);
	
	assign lb  = (op == 6'b100000);
	
	assign lh  = (op == 6'b100001);
	
	assign sw  = (op == 6'b101011);
	
	assign sb  = (op == 6'b101000);
	
	assign sh  = (op == 6'b101001);
	// branch
	assign beq = (op == 6'b000100);
	
	assign bne = (op == 6'b000101);
	
	assign branch = beq | bne;
	//
	assign jal = (op == 6'b000011);
	
	assign jr  = (op == 6'b000000) & (func == 6'b001000);
	
	assign j   = (op == 6'b000010);

	assign nop = (op == 6'b000000) & (func == 6'b000000);
	//
	assign mfc0 = (op == 6'b010000) & (rs == 5'b00000);
	
	assign mtc0 = (op == 6'b010000) & (rs == 5'b00100);
	
	assign eret = (instr == 32'b010000_1000_0000_0000_0000_0000_011000);
	
	assign syscall = (op == 6'b000000) & (func == 6'b001100);
	
	// Control signals  //
	assign D_beq = beq;
	
	assign D_bne = bne;
	
	assign D_RegDst = cal_r || mf ;
	
	assign D_Extop = addi || lw || sw || branch || lb || lh || sb || sh;
	
	assign D_Jump = jal || j; 
	
	assign D_Jr = jr;
	
	assign D_md = md;
	
	assign D_mf = mf;
	
	assign D_mt = mt;
	
	assign D_excRI = !(cal_r | cal_i | md | mt | mf | branch | nop | jal | jr | lb | lh | lw | sb | sh | sw |
	                    mfc0 | mtc0 | eret | syscall);
							  
	assign D_excSyscall = syscall;

   assign D_eret = eret;

	assign D_delay = beq || bne || jal || jr;
	
	assign E_ALUctrl = (add || addi || lw || sw || lb || lh || sb || sh) ? 3'b000 :
						  (sub)             ? 3'b001 :
						  (andr || andi)                   ? 3'b010 :
						  (ori || orr)             ? 3'b011 :
						  (lui)                    ? 3'b100 :
						  (slt)                    ? 3'b101 :
						  (sltu)                   ? 3'b110 :
						  3'b111 ;

	assign E_ALUSrc = cal_i || lw || sw || lb || lh || sb || sh;
	
	assign E_type = (mult) ? 4'b0000 :
						 (multu) ? 4'b0001 :
						 (div)  ? 4'b0010  :
						 (divu) ? 4'b0011  :
						 (mfhi) ? 4'b0100 :
						 (mflo) ? 4'b0101 :
						 (mthi) ? 4'b0110 :
						 (mtlo) ? 4'b0111 :
						 4'b1000;
						 
	assign E_overflowAri = add || addi || sub;	

	assign E_overflowDM = lw || lb || lh || sw || sh || sb;
	
	assign E_mtc0 = mtc0;
	
	assign M_MemWrite = sw || sb || sh;
	
	assign M_Lctrl = (lw || sw) ? 2'b00 :
						  (lb || sb) ? 2'b01 :
						  (lh || sh) ? 2'b10 :
						  2'b0 ;
						  	
	assign M_load = lw || lb || lh;
	
	assign M_store = sw || sb || sh;
	
	assign M_mtc0 = mtc0;
	
	assign M_eret = eret;
	
	assign M_mfc0 = mfc0;
	
	assign W_RegWrite = cal_r || cal_i || lw || jal || lb || lh || mf || mfc0;
	
	assign W_Jalsave = jal;
	
	assign W_MemtoReg = lw || lb || lh || mf || mfc0;   
	
	assign W_mf = mf; 
	
	// hazard signals  //            
	// 只有对后面有影响的指令才会作为fwdst
	assign fwdst_addr = (cal_r || mf) ? instr[15:11] :
							  (cal_i || lw || lb || lh || mfc0) ? instr[20:16] :
							  (jal) ? 5'd31 :
							  5'b0;
	
	assign FW_Dsrc = (cal_r || cal_i) ? `ALUret :           // M
	                // () ? `sign_imm :   // E
						  (jal)            ? `pc8    :
						  (lw || lb || lh) ? `DMout  :             // W
						  (mf)             ? `MDout  :
						  (mfc0)           ? `CP0    :
						  4'd0;
	
   /*  stall —— Tuse、Tnew      */
	assign D_Tuse_rs = (branch|| jr) ? 4'd0 :
						  (cal_r || ori || addi || andi || lw || sw || lb || lh || sb || sh || md || mt) ? 4'd1 :
						  4'd3;                     // 用不着的就是周期为3
	
	assign D_Tuse_rt = (branch) ? 4'd0 :
						  (cal_r || md) ? 4'd1 :
						  (sw || sb || sh) ? 4'd2 :
						  4'd3;
						  
	assign E_Tnew = (cal_r || cal_i || mf) ? 4'd1 :
						 (lw || lb || lh || mfc0) ? 4'd2 :
						 4'd0;

	assign M_Tnew = (lw || lb || lh || mfc0) ? 4'd1 :
						 4'd0;

	
	
	

endmodule
