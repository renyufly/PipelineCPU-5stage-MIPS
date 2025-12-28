`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    22:18:02 12/01/2022 
// Design Name: 
// Module Name:    M_BE 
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
module M_BE(
	 input [1:0] M_Lctrl,
	 input [1:0] A,
	 input M_MemWrite,
	 input [31:0] M_FW_rt,
	 output reg [3:0] m_data_byteen,
	 output reg [31:0] m_data_wdata
    );

	always@(*) begin
		if(M_MemWrite == 1'b1) begin
			if(M_Lctrl == 2'b00) begin
				m_data_byteen = 4'b1111;
				m_data_wdata = M_FW_rt;
			end
			else if(M_Lctrl == 2'b10) begin      // sh/lh
				if(A[1] == 1'b0) begin
					m_data_byteen = 4'b0011;
					m_data_wdata = M_FW_rt;
					m_data_wdata[15:0] = M_FW_rt[15:0];
				end
				else if(A[1] == 1'b1) begin
					m_data_byteen = 4'b1100;
					m_data_wdata = M_FW_rt;
					m_data_wdata[31:16] = M_FW_rt[15:0];
				end
			end
			else if(M_Lctrl == 2'b01) begin    // sb/lb
				if(A == 2'b00) begin
					m_data_byteen = 4'b0001;
					m_data_wdata = M_FW_rt;
					m_data_wdata[7:0] = M_FW_rt[7:0];
				end
				else if(A == 2'b01) begin
					m_data_byteen = 4'b0010;
					m_data_wdata = M_FW_rt;
					m_data_wdata[15:8] = M_FW_rt[7:0];
				end
				else if(A == 2'b10) begin
					m_data_byteen = 4'b0100;
					m_data_wdata = M_FW_rt;
					m_data_wdata[23:16] = M_FW_rt[7:0];
				end
				else if(A == 2'b11) begin
					m_data_byteen = 4'b1000;
					m_data_wdata = M_FW_rt;
					m_data_wdata[31:24] = M_FW_rt[7:0];
				end
			end
		end 
		else begin 
			m_data_byteen = 4'b0000;
		end
	end

endmodule
