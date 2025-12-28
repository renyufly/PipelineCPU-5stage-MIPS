`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    23:30:45 10/30/2022 
// Design Name: 
// Module Name:    dataPath 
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
module dataPath(
	input clk,
	input reset,
	input MemtoReg,
	input MemWrite,
	input Branch,
	input [2:0] ALUctrl,
	input ALUSrc,
	input RegDst,
	input RegWrite,
	input Extop,
	input Jump,
	input Jalsave,
	input Jr,
	input [1:0] Lctrl,
	output [5:0] op,
	output [5:0] func
    );
	wire [31:0] npc, pc, pc4, instr, SrcA, SrcB, WD3, SrcB_a, sign_imm, ALUret, DM_ret;
	wire [4:0] rs, rt, rd, shamt, WA3;
	wire [15:0] imm;
	wire zero;

	ifu IFU (
    .npc(npc), 
    .clk(clk), 
    .reset(reset), 
    .pc(pc), 
    .instr(instr)
    );

	splitter Instr_Splitter (
    .instr(instr), 
    .op(op), 
    .func(func), 
    .rs(rs), 
    .rt(rt), 
    .rd(rd), 
    .shamt(shamt), 
    .imm(imm)
    );
	 
	mux2_5 WA_3 (
	  .in1(rt),
	  .in2(rd),
	  .op(RegDst),
	  .out(WA3)
	);
	
	mux2_32 WD_3 (
    .in1(ALUret), 
    .in2(DM_ret),     
    .op(MemtoReg), 
    .out(WD3)
    );
	
	grf GRF (
    .pc(pc), 
	 .pc4(pc4),
    .clk(clk), 
    .reset(reset), 
    .A1(rs), 
    .A2(rt), 
    .A3(WA3), 
    .WD3(WD3), 
    .WE3(RegWrite), 
	 .jump(Jump),
    .RD1(SrcA), 
    .RD2(SrcB)
    );
	 
	 ext EXT (
    .imm(imm), 
    .extop(Extop), 
    .ret(sign_imm)
    );
	 
	 mux2_32 SrcB_1 (
		.in1(SrcB), 
      .in2(sign_imm), 
      .op(ALUSrc), 
      .out(SrcB_a)
	 );
	
	alu ALU (
    .SrcA(SrcA), 
    .SrcB(SrcB_a), 
    .ALUctrl(ALUctrl), 
    .ALUret(ALUret), 
    .zero(zero)
    );
	
	dm DM (
    .pc(pc), 
    .clk(clk), 
    .reset(reset), 
    .WE(MemWrite), 
    .A(ALUret), 
    .D(SrcB), 
	 .Lctrl(Lctrl),
    .ret(DM_ret)
    );
	
	npc NPC (
    .pc(pc), 
    .instr(instr), 
    .sign_imm(sign_imm), 
    .SrcA(SrcA), 
    .zero(zero), 
    .Branch(Branch), 
    .Jump(Jump), 
    .Jr(Jr), 
    .pc4(pc4), 
    .npc(npc)
    );
	
	
	
	

endmodule
