`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    23:34:38 12/01/2022 
// Design Name: 
// Module Name:    E_MD 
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
module E_MD(
	 input clk,
	 input reset,
	 input req,
	 input [31:0] rs,
    input [31:0] rt,
    input [3:0] E_type,
    output E_busy,
    output [31:0] MDout
    );

	reg [31:0] HI, LO;     // HI、LO register
	reg [31:0] tmp_hi, tmp_lo;   // 运算周期结束前不会放到HiLo里
	reg busy;
	
	integer cnt = 0;        // 计数，乘法5个周期； 除法10个周期
	
	initial begin
		busy <= 1'b0;
		cnt <= 0;
		HI <= 32'b0;
		LO <= 32'b0;
	end

	wire mult, multu, div, divu, mfhi, mflo, mthi, mtlo;
	
	assign mult = (E_type == 4'b0000);
	assign multu = (E_type == 4'b0001);
	assign div = (E_type == 4'b0010);
	assign divu = (E_type == 4'b0011);
	assign mfhi = (E_type == 4'b0100);
	assign mflo = (E_type == 4'b0101);
	assign mthi = (E_type == 4'b0110);
	assign mtlo = (E_type == 4'b0111);

	wire start;
	
	assign start = mult | multu | div | divu;
	
	assign E_busy = start | busy;

	assign MDout = (mfhi) ? HI :
						(mflo) ? LO :
						32'd0;

	
	always@(posedge clk) begin
		if(reset) begin
			busy <= 1'b0;
			cnt <= 0;
			HI <= 32'b0;
			LO <= 32'b0;
		end
		else if(!req) begin         //在进入中断或异常状态时，若受害指令及后续指令已改变了 MDU 的状态，则无需恢复。
			if(cnt == 0) begin
				if(mthi) begin
					HI <= rs;
				end
				else if(mtlo) begin
					LO <= rs;
				end
				else if(mult) begin  
					busy <= 1'b1;
					cnt <= 5;         //
					{tmp_hi, tmp_lo} <= $signed(rs) * $signed(rt);
				end
				else if(multu) begin
					busy <= 1'b1;
					cnt <= 5;
					{tmp_hi, tmp_lo} <= rs * rt;
				end
				else if(div) begin
					busy <= 1'b1;
					cnt <= 10;
					tmp_lo <= $signed(rs) / $signed(rt);
					tmp_hi <= $signed(rs) % $signed(rt);
				end
				else if(divu) begin
					busy <= 1'b1;
					cnt <= 10;
					tmp_lo <= rs / rt;
					tmp_hi <= rs % rt;
				end
			end	
			else if(cnt == 1) begin     // 周期结束
					cnt <= 0;
					busy <= 1'b0;
					HI <= tmp_hi;
					LO <= tmp_lo;
			end
			else begin
				cnt <= cnt - 1;     //
			end
			 
		end
		
		
	end





endmodule
