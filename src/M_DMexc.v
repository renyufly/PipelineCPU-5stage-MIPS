`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////
`define Start_DM        32'h0000_0000
`define End_DM          32'h0000_2fff
`define Start_Timer0    32'h0000_7f00
`define End_Timer0      32'h0000_7f0b
`define Start_Timer1    32'h0000_7f10
`define End_Timer1      32'h0000_7f1b
`define Start_Int       32'h0000_7f20     //中断发生器地址
`define End_Int         32'h0000_7f23

module M_DMexc(
	 input load,
	 input store,
	 input M_excOvDM,     //计算地址时加法溢出
	 input [31:0] Addr,   //取数地址
	 input [1:0] M_Lctrl,
	 
	 output M_excAdEL,
	 output M_excAdES
    );
	 
	 wire excAlign, excOutRange, excTimer, excSaveCount;
	 
	 assign excAlign = ((M_Lctrl == 2'b00) && (|Addr[1:0])) ||
							 ((M_Lctrl == 2'b10) && (Addr[0]) );     //地址没对齐
	 
	 assign excOutRange = !( ((Addr >= `Start_DM) && (Addr <= `End_DM)) ||
								    ((Addr >= `Start_Timer0) && (Addr <= `End_Timer0)) ||
									 ((Addr >= `Start_Timer1) && (Addr <= `End_Timer1)) ||
									 ((Addr >= `Start_Int) && (Addr <= `End_Int))
								  );              //地址超范围
								  
	 assign excTimer = (M_Lctrl != 2'b00) && (((Addr >= `Start_Timer0) && (Addr <= `End_Timer0)) ||
									 ((Addr >= `Start_Timer1) && (Addr <= `End_Timer1)));  //存取Timer值

	 assign excSaveCount =  (Addr >= 32'h0000_7f08 && Addr <= 32'h0000_7f0b) ||
                           (Addr >= 32'h0000_7f18 && Addr <= 32'h0000_7f1b);    //向计时器的 Count 寄存器存值

	 
	 assign M_excAdEL = load && (M_excOvDM || excAlign || excOutRange || excTimer);
	
	 assign M_excAdES = store && (M_excOvDM || excAlign || excOutRange || excTimer || excSaveCount);


endmodule
