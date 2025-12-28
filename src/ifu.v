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
	input stall,         // stall
	output reg [31:0] pc        // pc值要用寄存器储存起来 
    );
	
	
	initial begin
		pc = 32'h0000_3000;
	end
	      
	
	always@(posedge clk) begin
		if(reset) begin
			pc <= 32'h0000_3000;
		end
		else begin
			if(!stall) begin
				pc <= npc;
			end	
		end 
		
	end
	
	

endmodule
