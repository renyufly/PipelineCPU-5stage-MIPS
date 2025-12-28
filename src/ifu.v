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
module ifu(
	input [31:0] npc,
	input clk,
	input reset,
	output reg [31:0] pc,        // pc值要用寄存器储存起来 
	output [31:0] instr
    );
	
	reg [31:0] IM [0:4095];
	
	initial begin
		pc <= 32'h0000_3000;
		$readmemh("code.txt",IM);
	end
	
	wire [31:0] addr = pc - 32'h0000_3000;
	
	assign instr = IM[addr[13:2]];       // 取指令是从IM的0号寄存器往后读。
	
	always@(posedge clk) begin
		if(reset) begin
			pc <= 32'h0000_3000;
		end
		else begin
			pc <= npc;
		end
	end
	
	

endmodule
