`timescale 1ns / 1ps

`define IM SR[15:10]
`define EXL SR[1]
`define IE SR[0]

`define BD Cause[31]
`define IP Cause[15:10]
`define ExcCode Cause[6:2]

module CP0(
	 input clk,
	 input reset,
	 input en,                  //写使能信号——mtc0
	 input [4:0] CP0Add,        //寄存器地址
	 input [31:0] CP0In,        //CP0 写入数据。
	 input [31:0] VPC,          //受害 PC
	 input BDIn,                //是否是延迟槽指令
	 input [4:0] ExcCodeIn,     //记录异常类型  ExcCode
	 input [5:0] HWInt,         //输入中断信号
	 input EXLClr,              //复位 EXL ——eret
	 
	 output [31:0] CP0Out,     //CP0 读出数据
	 output [31:0] EPCOut,     //EPC 的值
	 output Req                //进入处理程序请求
    );

	 reg [31:0] SR, Cause, EPC;
	 
	 wire IntReq, ExcReq;
	 wire [31:0] tmp_EPC;
	 
	initial begin
		SR <= 32'd0;
		Cause <= 32'd0;
		EPC <= 32'd0;
	end
	/*    req      */
	assign IntReq = (|(HWInt & `IM)) & !`EXL & `IE;     //外部中断
   assign ExcReq = (|ExcCodeIn) & !`EXL;
   assign Req  = IntReq | ExcReq;
	
	assign CP0Out = (CP0Add == 5'd12) ? SR :
						 (CP0Add == 5'd13) ? Cause :
						 (CP0Add == 5'd14) ? EPCOut :
						 32'd0;
						 
	assign tmp_EPC = (Req) ? (BDIn ? VPC-32'd4 : VPC) : EPC;				 
						 
	assign EPCOut = tmp_EPC;				 
	
	always@(posedge clk or posedge reset) begin
		if(reset) begin
			SR <= 32'd0;
			Cause <= 32'd0;
			EPC <= 32'd0;
		end
		else begin
			if(EXLClr) begin
				`EXL <= 1'b0;
			end
			
			if(Req) begin
				`ExcCode <= IntReq ? 5'b0 : ExcCodeIn;
            `EXL <= 1'b1;
            EPC <= tmp_EPC;
            `BD <= BDIn;
			end
			else if(en) begin
				 if (CP0Add == 5'd12) begin      //mtc0
					SR <= CP0In;
				 end
             else if (CP0Add == 5'd14) begin
					EPC <= CP0In;
				 end
			
			end
			`IP <= HWInt;
		end
	end




endmodule
