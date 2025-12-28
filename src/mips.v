`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    20:08:57 10/30/2022 
// Design Name: 
// Module Name:    mips 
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
module mips(
    input clk,
    input reset
    );
	wire [5:0] op, func;
	wire [2:0] ALUctrl;
	wire MemtoReg, MemWrite, Branch, ALUSrc, RegDst, RegWrite, Extop, Jump, Jalsave, Jr;
	wire [1:0] Lctrl;

	

dataPath DataPath (
    .clk(clk), 
    .reset(reset), 
    .MemtoReg(MemtoReg), 
    .MemWrite(MemWrite), 
    .Branch(Branch), 
    .ALUctrl(ALUctrl), 
    .ALUSrc(ALUSrc), 
    .RegDst(RegDst), 
    .RegWrite(RegWrite), 
    .Extop(Extop), 
    .Jump(Jump), 
    .Jalsave(Jalsave), 
    .Jr(Jr), 
	 .Lctrl(Lctrl),
    .op(op), 
    .func(func)
    );

ctrl Controller (
    .op(op), 
    .func(func), 
    .MemtoReg(MemtoReg), 
    .MemWrite(MemWrite), 
    .Branch(Branch), 
    .ALUctrl(ALUctrl), 
    .ALUSrc(ALUSrc), 
    .RegDst(RegDst), 
    .RegWrite(RegWrite), 
    .Extop(Extop), 
    .Jump(Jump), 
    .Jalsave(Jalsave), 
    .Jr(Jr),
	 .Lctrl(Lctrl)
    );






endmodule
