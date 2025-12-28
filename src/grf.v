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
module D_grf(
	input [31:0] pc, 
	input clk,
	input reset,
	input [4:0] A1,
	input [4:0] A2,
	input [4:0] A3,
	input [31:0] WD3,
	input WE3,
	input Jalsave,
	output [31:0] RD1,
	output [31:0] RD2,
	output [4:0] w_grf_addr,
	output [31:0] w_grf_wdata
    );
	
	wire [31:0] D3;
	wire [4:0] WA3;
	
	reg [31:0] GRF [0:31]; 
	
	assign D3 = (Jalsave) ? pc + 32'd8 : WD3;
	
	assign WA3 = (Jalsave) ? 5'd31 : A3;
	
	assign w_grf_addr = WA3;        //
	assign w_grf_wdata = D3;
	
	assign RD1 = ((A1 == WA3) && A1 && WE3) ? D3 : GRF[A1];   // 内部转发 
	assign RD2 = ((A2 == WA3) && A2 && WE3) ? D3 : GRF[A2];   // 内部转发
	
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
			if(Jalsave) begin
				GRF[31] <= D3;
			end
			else begin
				if(WA3 != 5'b0) begin     // grf[0]不能改，必须始终为0
					GRF[WA3] <= D3;
				end
			end
		end
		
		
	end



endmodule
