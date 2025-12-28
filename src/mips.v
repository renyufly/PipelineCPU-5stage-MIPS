`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
`include "constant.v"

module mips(
    input clk,
    input reset,	 
	 input interrupt,              // 外部中断信号
    output [31:0] macroscopic_pc, // 宏观 PC
	 
	 input [31:0] i_inst_rdata,        //对应的 32 位指令
    input [31:0] m_data_rdata,        //M_DM存储的相应数据
    output [31:0] i_inst_addr,        //进行取指操作的 F 流水级 PC
    output [31:0] m_data_addr,        //DM待写入地址
    output [31:0] m_data_wdata,       //待写入数据
    output [3:0] m_data_byteen,        //字节使能信号
	 
	 output [31:0] m_int_addr,     // 中断发生器待写入地址
    output [3 :0] m_int_byteen,   // 中断发生器字节使能信号
	 
    output [31:0] m_inst_addr,       //M 级 PC
    output w_grf_we,                 //GRF 写使能信号
    output [4:0] w_grf_addr,         //GRF 中待写入寄存器编号
    output [31:0] w_grf_wdata,       //GRF 中待写入数据
    output [31:0] w_inst_addr        //W 级 PC
    );
	 
	 wire [5:0] HWInt;    //中断
	 wire IRQ0, IRQ1, T0_WE, T1_WE;
	 wire selT0, selT1;
	 wire [31:0] Addr, TDout0, TDout1, T_Din, PerData;
	 wire Timer_WE;
	 wire [31:2] Taddr;
	
	 CPU CPU (
    .clk(clk), 
    .reset(reset), 
    
	 .HWInt(HWInt),
    .macroscopic_pc(macroscopic_pc),
	 .PerData(PerData),     //计时器的输出结果，传进去当lw的结果
	 
    .i_inst_rdata(i_inst_rdata), 
    .m_data_rdata(m_data_rdata), 
    .i_inst_addr(i_inst_addr), 
    .m_data_addr(m_data_addr), 
    .m_data_wdata(m_data_wdata), 
    .m_data_byteen(m_data_byteen), 
    .m_int_addr(m_int_addr), 
    .m_int_byteen(m_int_byteen), 
    .m_inst_addr(m_inst_addr), 
    .w_grf_we(w_grf_we), 
    .w_grf_addr(w_grf_addr), 
    .w_grf_wdata(w_grf_wdata), 
    .w_inst_addr(w_inst_addr),
	 .Timer_WE(Timer_WE),
	 .T_Din(T_Din)
    );

	/*   Bridge             */
	assign Addr = {m_data_addr[31:2], 2'b00};
	assign Taddr = m_data_addr[31:2];
	assign selT0 = (Addr >= 32'h0000_7f00) && (Addr <= 32'h0000_7f0b);   //根据地址不同选择不同的Timer输出
   assign selT1 = (Addr >= 32'h0000_7f10) && (Addr <= 32'h0000_7f1b);
   assign T0_WE = selT0 && Timer_WE;      //写使能sw
   assign T1_WE = selT1 && Timer_WE;
	
	assign PerData =  selT0 ? TDout0 :
                     selT1 ? TDout1 :
                     32'd0;
   
	assign HWInt = {3'b0, interrupt, IRQ1, IRQ0};   //输入中断信号

	/*   Timer             */
	Timer Timer0 (
    .clk(clk), 
    .reset(reset), 
    .Addr(Taddr),    //M级数据写入地址
    .WE(T0_WE), 
    .Din(T_Din),     //M级的RT转发数据
    .Dout(TDout0),   //输出,使用lw/sw
    .IRQ(IRQ0)        //中断请求
    );
	 
	 Timer Timer1 (
    .clk(clk), 
    .reset(reset), 
    .Addr(Taddr), 
    .WE(T1_WE), 
    .Din(T_Din), 
    .Dout(TDout1), 
    .IRQ(IRQ1)
    );




endmodule
