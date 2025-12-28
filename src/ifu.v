`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    21:21:24 10/30/2022 
// Design Name: 
// Module Name:    ifu 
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
module F_ifu(
	input [31:0] npc,
	input clk,
	input reset,
	input [31:0] EPC,
	input D_eret,
	input req,
	input stall,         // stall
	output F_excAdEL,
	output [31:0] pc        // pc值要用寄存器储存起来 
    );
	
	reg [31:0] tmp_pc;
	
	initial begin
		tmp_pc <= 32'h0000_3000;
	end
	  
	assign F_excAdEL = ((|pc[1:0]) || pc > 32'h0000_6ffc || pc < 32'h0000_3000) && !D_eret;
	
	assign pc = D_eret ? EPC : tmp_pc;
	
	always@(posedge clk) begin
		if(reset) begin
			tmp_pc <= 32'h0000_3000;
		end
		else begin
			if((!stall) | req) begin
				tmp_pc <= npc;
			end	
		end 
	end
	
	

endmodule
