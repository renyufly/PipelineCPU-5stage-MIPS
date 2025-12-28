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
module E_alu(
	input E_overflowAri,
	input E_overflowDM,
	input [31:0] SrcA,
	input [31:0] SrcB,
	input [2:0] ALUctrl,
	output [31:0] ALUret,
	output E_excOv,
	output E_excOvDM
    );
	 
	 wire [31:0] ret_slt, ret_sltu;
	 
	 assign ret_slt = ($signed(SrcA) < $signed(SrcB)) ? 32'b1 : 32'b0;
	 assign ret_sltu = (SrcA < SrcB) ? 32'b1 : 32'b0;	 
                                              // assign是并行
	assign ALUret = (ALUctrl == 3'b000) ? (SrcA + SrcB) :
						 (ALUctrl == 3'b001) ? (SrcA - SrcB) :
						 (ALUctrl == 3'b010) ? (SrcA & SrcB) :
						 (ALUctrl == 3'b011) ? (SrcA | SrcB) :
						 (ALUctrl == 3'b100) ? (SrcB << 32'd16) :
						 (ALUctrl == 3'b101) ? ret_slt       :
						 (ALUctrl == 3'b110) ? ret_sltu      :
						 32'b0 ;
	
	//溢出判断   //
	wire [32:0] exA, exB;
	assign exA = {SrcA[31], SrcA};
	assign exB = {SrcB[31], SrcB};
	wire [32:0] exAdd, exSub;
	assign exAdd = exA + exB;
	assign exSub = exA - exB;
	
	assign E_excOv = (E_overflowAri) && (
							((ALUctrl == 3'b000) && (exAdd[32] != exAdd[31]) ) ||
							((ALUctrl == 3'b001) && (exSub[32] != exSub[31]) )
							);
							
	assign E_excOvDM = (E_overflowDM) && (
							  (ALUctrl == 3'b000) && (exAdd[32] != exAdd[31])
							 );
	
	
	

endmodule
