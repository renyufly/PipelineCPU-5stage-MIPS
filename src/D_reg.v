`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    23:05:48 11/07/2022 
// Design Name: 
// Module Name:    D_reg 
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

module D_reg(
	input clk,
	input reset,
	input req,
	input stall,         // stall
	
	input [31:0] F_instr,	
	input [31:0] F_pc,
	input [4:0] F_excCode,
	input F_bd,

	output reg [31:0] D_instr,
	output reg [31:0] D_pc,
	output reg [4:0] D_excCode_reg,
	output reg D_bd
    );
	 
	 
	 initial begin
		D_instr = 32'b0; 
		D_pc = `pc_Default;
		D_excCode_reg = 5'd0;
		D_bd <= 1'b0;
	 end

	always@(posedge clk) begin
		if(reset | req) begin
			D_instr <= 32'b0;      // 清零
		   D_pc <= req ? 32'h0000_4180 : `pc_Default;
			D_excCode_reg <= 5'd0;
			D_bd <= 1'b0;
		end
		else begin
			if(!stall) begin
			if(F_instr === 32'hxxxxxxxx) begin
				D_instr <= 32'b0;
			end
			else begin
				D_instr <= F_instr;
			end
			 
		   D_pc <= F_pc;        // 正常传递
			D_excCode_reg <= F_excCode;
			D_bd <= F_bd;
			end
		end
	
	
	end



endmodule
