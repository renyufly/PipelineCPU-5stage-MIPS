`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    22:37:11 12/01/2022 
// Design Name: 
// Module Name:    M_Lext 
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
module M_Lext(
	 input [31:0] m_data_rdata,
	 input [1:0] M_Lctrl,
	 input [1:0] A,
	 output reg [31:0] M_WD3
    );

	always@(*) begin
		if(M_Lctrl == 2'b00) begin
			M_WD3 = m_data_rdata;
		end
		else if(M_Lctrl == 2'b10) begin     // sh/lh
			if(A[1] == 1'b0) begin
				M_WD3 = {{16{m_data_rdata[15]}}, m_data_rdata[15:0]};
			end
			else if(A[1] == 1'b1) begin
				M_WD3 = {{16{m_data_rdata[31]}}, m_data_rdata[31:16]};
			end
		end
		else if(M_Lctrl == 2'b01) begin     // sb/lb
			if(A == 2'b00) begin
				M_WD3 = {{24{m_data_rdata[7]}}, m_data_rdata[7:0]};
			end
			else if(A == 2'b01) begin
				M_WD3 = {{24{m_data_rdata[15]}}, m_data_rdata[15:8]};
			end
			else if(A == 2'b10) begin
				M_WD3 = {{24{m_data_rdata[23]}}, m_data_rdata[23:16]};
			end
			else if(A == 2'b11) begin
				M_WD3 = {{24{m_data_rdata[31]}}, m_data_rdata[31:24]};
			end
		end
	end



endmodule
