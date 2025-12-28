`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    23:21:25 11/07/2022 
// Design Name: 
// Module Name:    E_reg 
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

module E_reg(
	 input clk,
	 input reset,
	 input req,
	 input stall,    // stall
	 
	 input [31:0] D_pc,
	 input [31:0] D_instr,
	 input [4:0] D_A3,
	 input [31:0] D_RD1,
	 input [31:0] D_RD2,
	 input [31:0] D_WD3,
	 input [31:0] D_sign_imm,
	 input D_mf,
	 input [4:0] D_excCode,
	 input D_bd,
	 
	 output reg E_mf,
	 output reg [31:0] E_pc,
	 output reg [31:0] E_instr,
	 output reg [4:0] E_A3,
	 output reg [31:0] E_RD1,
	 output reg [31:0] E_RD2,
	 output reg [31:0] E_WD3,
	 output reg [31:0] E_sign_imm,
	 output reg [4:0] E_excCode_reg,
	 output reg E_bd
    );

	initial begin
		E_pc <= `pc_Default;
		E_instr <= 32'b0;
		E_A3 <= 5'b0;
		E_RD1 <= 32'b0;
		E_RD2 <= 32'b0;
		E_WD3 <= 32'b0;
		E_sign_imm <= 32'b0;
		E_mf <= 1'b0;
		E_excCode_reg <= 5'D0;
		E_bd <= 1'b0;
	 end

	always@(posedge clk) begin
		if(reset || stall || req) begin
			E_pc <= stall ? D_pc : (req ? 32'h0000_4180 : `pc_Default);    //ÓÅÏÈ¿¼ÂÇÀ¨ºÅÄÚ  //
			E_instr <= 32'b0;
			E_RD1 <= 0;
			E_RD2 <= 0;
			E_A3 <= 0;
			E_WD3 <= 0;
			E_sign_imm <= 32'b0;
			E_mf <= 1'b0;
			E_excCode_reg <= 5'D0;
			E_bd <= stall ? D_bd : 1'b0;   //
		end
		else begin
			if(!stall) begin
				E_pc <= D_pc;
				E_instr <= D_instr;
				E_RD1 <= D_RD1;
				E_RD2 <= D_RD2;
				E_A3 <= D_A3;
				E_WD3 <= D_WD3;
				E_sign_imm <= D_sign_imm;
				E_mf <= D_mf;
				E_excCode_reg <= D_excCode;
				E_bd <= D_bd;
			end
		end
	end


endmodule
