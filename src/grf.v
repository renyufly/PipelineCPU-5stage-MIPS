`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    20:37:22 10/30/2022 
// Design Name: 
// Module Name:    grf 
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
module grf(
	input [31:0] pc, 
	input [31:0] pc4,
	input clk,
	input reset,
	input [4:0] A1,
	input [4:0] A2,
	input [4:0] A3,
	input [31:0] WD3,
	input WE3,
	input jump,
	output [31:0] RD1,
	output [31:0] RD2
    );

	reg [31:0] GRF [0:31];
	
	assign RD1 = GRF[A1];
	assign RD2 = GRF[A2];
	
	integer i;
	
	initial begin             // 寄存器初始化为0
		for(i = 0; i<32; i = i+1) begin
				GRF[i] <= 32'b0;
			end
	end
	
	always@(posedge clk) begin
		if(reset) begin                      // 同步复位，寄存器清零
			for(i = 0; i<32; i = i+1) begin   
				GRF[i] <= 32'b0;
			end
		end
		else if(WE3) begin
			if(jump) begin
				GRF[31] <= pc4;
				$display("@%h: $%d <= %h", pc, 5'd31, pc4);
			end
			else begin
				if(A3 != 5'b0) begin     // grf[0]不能改，必须始终为0
					GRF[A3] <= WD3;
				end
				$display("@%h: $%d <= %h", pc, A3, WD3);
			end
		end
		
		
	end



endmodule
