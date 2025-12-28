`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    23:40:33 11/07/2022 
// Design Name: 
// Module Name:    M_reg 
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
`define pc_Default 32'h0000_3000

module M_reg(
	input clk,
	input reset,
	input req,
	
	input [31:0] E_pc,
   input [31:0] E_instr,
	input [4:0] E_A3,
	input [31:0] E_ALUret,
	input [31:0] E_WD3,
	input [31:0] E_RD2,
	input [31:0] E_sign_imm,
	input [31:0] E_MDout,
	input E_mf,
	input [4:0] E_excCode,
	input E_excOvDM,
	input E_bd,
	
	output reg M_mf,
	output reg [31:0] M_pc,
   output reg [31:0] M_instr,
	output reg [4:0] M_A3,
	output reg [31:0] M_ALUret,
	output reg [31:0] M_WD3,
	output reg [31:0] M_RD2,
	output reg [31:0] M_sign_imm,
	output reg [31:0] M_MDout,
	output reg [4:0] M_excCode_reg,
	output reg M_excOvDM,
	output reg M_bd
    );

	initial begin
		M_pc <= `pc_Default;
		M_instr <= 32'b0;
		M_A3 <= 5'b0;
		M_ALUret <= 32'b0;
		M_WD3 <= 32'b0;	
		M_RD2 <= 32'b0;
		M_MDout <= 32'b0;
		M_mf <= 1'b0;
		M_excCode_reg <= 5'd0;
		M_excOvDM <= 1'b0;
		M_bd <= 1'b0;
	 end

	always@(posedge clk) begin
		if(reset || req) begin
			M_pc <= req ? 32'h0000_4180 : `pc_Default;
			M_instr <= 32'b0;
			M_A3 <= 5'b0;
			M_ALUret <= 32'b0;
			M_WD3 <= 32'b0;			
			M_RD2 <= 32'b0;
			M_MDout <= 32'b0;
			M_mf <= 1'b0;
			M_excCode_reg <= 5'd0;
			M_excOvDM <= 1'b0;
			M_bd <= 1'b0;
		end
		else begin
			M_pc <= E_pc;
			M_instr <= E_instr;
			M_A3 <= E_A3;
			M_ALUret <= E_ALUret;
			M_WD3 <= E_WD3;			
			M_RD2 <= E_RD2;
			M_MDout <= E_MDout;
			M_mf <= E_mf;
			M_excCode_reg <= E_excCode;
			M_excOvDM <= E_excOvDM;
			M_bd <= E_bd;
		end
	
	
	end
	
	
	

endmodule
