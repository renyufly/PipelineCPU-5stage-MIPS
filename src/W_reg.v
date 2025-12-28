`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    23:51:21 11/07/2022 
// Design Name: 
// Module Name:    W_reg 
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

module W_reg(
	input clk,
	input reset,
	input req,
	
	input [31:0] M_pc,
	input [31:0] M_instr,
	input [4:0] M_A3,
	input [31:0] M_WD3,
	input [31:0] M_ALUret,
	input [31:0] M_sign_imm,
	input [31:0] M_MDout,
	input M_mf,
	input M_mfc0,
	input [31:0] M_CP0Out,
	
	output reg [31:0] W_pc,
	output reg [31:0] W_instr,
	output reg [4:0] W_A3,
	output reg [31:0] W_WD3,
	output reg [31:0] W_ALUret,
	output reg [31:0] W_sign_imm,
	output reg [31:0] W_MDout,
	output reg [31:0] W_CP0Out
    );

	initial begin
		W_pc <= `pc_Default;
		W_instr <= 32'b0;
		W_A3 <= 32'b0;
		W_WD3 <= 32'b0;
		W_ALUret <= 32'b0;
		W_MDout <= 32'b0;
		W_CP0Out <= 32'b0;
	end

	always@(posedge clk) begin
		if(reset | req) begin
			W_pc <= req ? 32'h0000_4180 : `pc_Default;
			W_instr <= 32'b0;
			W_A3 <= 32'b0;
			W_WD3 <= 32'b0;
			W_ALUret <= 32'b0;
			W_MDout <= 32'b0;
			W_CP0Out <= 32'b0;
		end
		else begin
			W_pc <= M_pc;
			W_instr <= M_instr;
			W_A3 <= M_A3;			
			W_ALUret <= M_ALUret;
			if(M_mf) begin
				W_WD3 <= M_MDout;
			end
			else if(M_mfc0) begin
				W_WD3 <= M_CP0Out;
			end
			else begin
				W_WD3 <= M_WD3;
			end
			W_MDout <= M_MDout;
			W_CP0Out <= M_CP0Out;  
		end
	
	end




endmodule
