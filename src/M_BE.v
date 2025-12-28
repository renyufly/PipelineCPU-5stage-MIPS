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
	 input [31:0] Addr,
	 input M_MemWrite,
	 input [31:0] M_FW_rt,
	 output reg [3:0] m_data_byteen,
	 output reg [3:0] m_int_byteen,
	 output reg [31:0] m_data_wdata
    );
	 
	 wire [1:0] A;
	 assign A = Addr[1:0];

	always@(*) begin
		if(M_MemWrite && (Addr >= 32'h0000_0000) && (Addr <= 32'h0000_2fff)) begin
			if(M_Lctrl == 2'b00) begin
				m_data_byteen = 4'b1111;
				m_data_wdata = M_FW_rt;
			end
			else if(M_Lctrl == 2'b10) begin      // sh
				if(A[1] == 1'b0) begin
					m_data_byteen = 4'b0011;
					m_data_wdata = M_FW_rt;
				end
				else if(A[1] == 1'b1) begin
					m_data_byteen = 4'b1100;
					m_data_wdata = M_FW_rt << 16;
				end
			end
			else if(M_Lctrl == 2'b01) begin    // sb
				if(A == 2'b00) begin
					m_data_byteen = 4'b0001;
					m_data_wdata = M_FW_rt;
				end
				else if(A == 2'b01) begin
					m_data_byteen = 4'b0010;
					m_data_wdata = M_FW_rt << 8;
				end
				else if(A == 2'b10) begin
					m_data_byteen = 4'b0100;
					m_data_wdata = M_FW_rt << 16;
				end
				else if(A == 2'b11) begin
					m_data_byteen = 4'b1000;
					m_data_wdata = M_FW_rt << 24;
				end
			end
		end 
		else if(M_MemWrite && (Addr >= 32'h0000_7F20) && (Addr <= 32'h0000_7F23)) begin
			if(M_Lctrl == 2'b00) begin
				m_int_byteen = 4'b1111;
				m_data_wdata = M_FW_rt;
			end
			else if(M_Lctrl == 2'b10) begin      // sh
				if(A[1] == 1'b0) begin
					m_int_byteen = 4'b0011;
					m_data_wdata = M_FW_rt;
				end
				else if(A[1] == 1'b1) begin
					m_int_byteen = 4'b1100;
					m_data_wdata = M_FW_rt << 16;
				end
			end
			else if(M_Lctrl == 2'b01) begin    // sb
				if(A == 2'b00) begin
					m_int_byteen = 4'b0001;
					m_data_wdata = M_FW_rt;
				end
				else if(A == 2'b01) begin
					m_int_byteen = 4'b0010;
					m_data_wdata = M_FW_rt << 8;
				end
				else if(A == 2'b10) begin
					m_int_byteen = 4'b0100;
					m_data_wdata = M_FW_rt << 16;
				end
				else if(A == 2'b11) begin
					m_int_byteen = 4'b1000;
					m_data_wdata = M_FW_rt << 24;
				end
			end
		end 
		else begin 
			m_data_byteen = 4'b0000;
			m_int_byteen = 4'b0000;
		end
	end

endmodule
