`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    20:10:30 10/30/2022 
// Design Name: 
// Module Name:    dm 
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
module M_dm(
	input [31:0] pc, 
	input clk,
	input reset,
	input WE,
	input [1:0] M_Lctrl,              // lb/lh/sb/sh的控制信号
	input [31:0] A,
	input [31:0] D,
	output [31:0] ret
    );
	
	wire [11:0] addr = A[13:2];     // DM最高3072，小于4096 = 2^12.
	
	wire [1:0] bhaddr = A[1:0];
	
	reg [31:0] DM [0:3071];
	
	
	wire [31:0] tmp = DM[addr];
	
	wire [7:0] tmp_8;
	
	assign tmp_8 = (bhaddr == 2'b00) ? tmp[7:0] :
						(bhaddr == 2'b01) ? tmp[15:8] :
						(bhaddr == 2'b10) ? tmp[23:16] :
						(bhaddr == 2'b11) ? tmp[31:24] :
						8'b0 ;
						
	wire [15:0] tmp_16;
	
	assign tmp_16 = (bhaddr == 2'b00) ? tmp[15:0] :
						 (bhaddr == 2'b10) ? tmp[31:16] :
						 16'b0 ;
						 
						  
	wire [31:0] Db;

	assign Db = (bhaddr == 2'b00) ? {tmp[31:8], D[7:0]} :
					(bhaddr == 2'b01) ? {tmp[31:16], D[7:0], tmp[7:0]} :
					(bhaddr == 2'b10) ? {tmp[31:24], D[7:0], tmp[15:0]} :
					(bhaddr == 2'b11) ? {D[7:0], tmp[23:0]} :
					32'b0 ;
					
	wire [31:0] Dh;

	assign Dh = (bhaddr == 2'b00) ? {tmp[31:16], D[15:0]} :
					(bhaddr == 2'b10) ? {D[15:0], tmp[15:0]} :
					32'b0 ;
	
	assign ret = (M_Lctrl == 2'b00) ? DM[addr] :             // lw
					 (M_Lctrl == 2'b01) ? {{24{tmp_8[7]}}, tmp_8} :     // lb
					 (M_Lctrl == 2'b10) ? {{16{tmp_16[15]}}, tmp_16} :  // lh
					 32'b0 ;
	
	integer i;
	
	initial begin
		for(i=0; i<3072; i=i+1) begin      // DM清零
				DM[i] <= 32'b0; 
		end
	end
	
	always@(posedge clk) begin
		if(reset) begin                      // DM清零
			for(i=0; i<3072; i=i+1) begin
				DM[i] <= 32'b0; 
			end
		end
		else if(WE)begin
			if(M_Lctrl == 2'b00) begin
				DM[addr] <= D;
				$display("%d@%h: *%h <= %h", $time, pc, A, D);
			end
			else if(M_Lctrl == 2'b01) begin    // sb
				DM[addr] <= Db;
				$display("%d@%h: *%h <= %h", $time, pc, A, Db);
			end
			else if(M_Lctrl == 2'b10) begin   // sh
				DM[addr] <= Dh;
				$display("%d@%h: *%h <= %h", $time, pc, A, Dh);
			end		
		end
	
	end


endmodule
