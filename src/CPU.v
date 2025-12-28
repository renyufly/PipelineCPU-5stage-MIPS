`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    22:59:46 12/08/2022 
// Design Name: 
// Module Name:    CPU 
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
`include "constant.v"
module CPU(
    input clk,
    input reset,
	 
	 input [5:0] HWInt,
    output [31:0] macroscopic_pc, // 宏观 PC
	 input [31:0] PerData,
	 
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
    output [31:0] w_inst_addr,        //W 级 PC
	 output Timer_WE,
	 output [31:0] T_Din
    );

// control signals    //	
	wire D_Extop, D_RegDst, D_beq, D_bne, D_Jump, D_Jr, D_md, D_mf, D_mt, D_eret, D_delay;
	wire E_ALUSrc, E_mf, E_mtc0;
	wire [2:0] E_ALUctrl;
	wire [3:0] E_type;
	wire M_mf, M_MemWrite, M_load, M_store, M_mtc0, M_eret, M_mfc0;	
	wire [1:0] M_Lctrl;	
	wire E_overflowAri;
	wire E_overflowDM;
	wire W_RegWrite, W_Jalsave, W_MemtoReg;

	// hazard signals     //
	wire [4:0] D_rs_addr, D_rt_addr, D_rd_addr, E_rs_addr, E_rt_addr, E_rd_addr, M_rt_addr,M_rd_addr; 
	wire [4:0] E_fwdst_addr, M_fwdst_addr, W_fwdst_addr;
	wire [31:0] D_rs, D_rt, E_rs, E_rt, M_rt;
	wire [31:0] E_FW_data, M_FW_data, W_FW_data;
	wire [31:0] D_FW_rs, D_FW_rt, E_FW_rs, E_FW_rt, M_FW_rt;
	wire [3:0] E_FW_Dsrc, M_FW_Dsrc, W_FW_Dsrc; 
	wire E_busy;
	/* stall   */
	wire [3:0] D_Tuse_rs, D_Tuse_rt, E_Tnew, M_Tnew; 
	wire stall;
	
	//
	wire [31:0] npc, F_pc, WD3, D_instr, D_pc, D_sign_imm; 
	wire [31:0] E_pc, E_instr, E_sign_imm, E_SrcB_a, E_ALUret, E_RD1, E_RD2, E_WD3, E_MDout; 
	wire [31:0] M_pc, M_instr, M_sign_imm,	M_RD2, M_WD3, M_ALUret, M_MDout;
	wire [31:0] W_instr, W_ALUret, W_sign_imm, W_WD3, W_MDout;  
					   
	wire [4:0] D_WA3, WA3, E_A3, M_A3, W_A3;
	wire [5:0] op, func;
	wire [15:0] imm;
	wire D_equal, D_equal_0, D_greater_0;
	
	/*  CP0   */
	wire req, F_bd, D_bd, E_bd, M_bd;
	wire [31:0] EPCOut, M_CP0Out, W_CP0Out;
	
	/* ExcCode   */
	wire F_excAdEL, D_excRI, D_excSyscall, E_excOv, E_excOvDM, M_excOvDM, M_excAdEL, M_excAdES;
	wire [4:0] F_excCode, D_excCode, E_excCode, M_excCode, D_excCode_reg, E_excCode_reg, M_excCode_reg;
	
	assign F_excCode = F_excAdEL ? `exc_AdEL : 5'd0;
	assign D_excCode = D_excCode_reg ? D_excCode_reg :      //当第一个条件和第二个条件都满足时结果是第一个的
							 D_excSyscall  ? `exc_Syscall  :
							 D_excRI       ? `exc_RI       :						 
							 5'd0;
	assign E_excCode =  E_excCode_reg ? E_excCode_reg :
                       E_excOv ? `exc_Ov :
                       5'd0;
	
    assign M_excCode =  M_excCode_reg ? M_excCode_reg :
                        M_excAdEL     ? `exc_AdEL     :
                        M_excAdES     ? `exc_AdES     :
                        5'd0; 
   //              //
	assign macroscopic_pc = M_pc;    //宏观PC
	assign T_Din = M_FW_rt;
   // stage F    //
	assign F_bd = (D_delay);

	F_ifu F_IFU (
    .npc(npc), 
    .clk(clk), 
    .reset(reset),
	 .EPC(EPCOut),   
	 .D_eret(D_eret),   
	 .req(req),
	 .stall(stall),
	 .F_excAdEL(F_excAdEL),
    .pc(F_pc) 
    );
	 
	 assign i_inst_addr = F_pc;
	  
	// stage D     //
	                           // pipeline Reg_stage D
	D_reg D_REG (
	 .clk(clk),
	 .reset(reset),
	 .req(req),
	 .stall(stall),    
	 .F_instr(i_inst_rdata),
	 .F_pc(F_pc),
	 .F_excCode(F_excCode),
	 .F_bd(F_bd),
	 .D_instr(D_instr), 
	 .D_pc(D_pc),
	 .D_excCode_reg(D_excCode_reg),
	 .D_bd(D_bd)
	);	
	                          // Control Unit_stage D
	ctrl D_ctrl (
    .instr(D_instr), 
    .D_equal(D_equal), 
    .D_equal_0(D_equal_0), 
    .D_greater_0(D_greater_0), 
    .D_Extop(D_Extop), 
    .D_RegDst(D_RegDst), 
    .D_beq(D_beq), 
	 .D_bne(D_bne),
    .D_Jump(D_Jump),  
    .D_Jr(D_Jr),
	 .D_Tuse_rs(D_Tuse_rs),
	 .D_Tuse_rt(D_Tuse_rt),
	 .D_md(D_md),
	 .D_mf(D_mf),
	 .D_mt(D_mt),
	 .D_excRI(D_excRI),
	 .D_excSyscall(D_excSyscall),
	 .D_eret(D_eret),
	 .D_delay(D_delay)
    );

	splitter D_Instr_Splitter (
    .instr(D_instr), 
    .op(op), 
    .func(func), 
    .rs(D_rs_addr), 
    .rt(D_rt_addr), 
    .rd(D_rd_addr), 
    .imm(imm)
    );
	 
	mux2_5 D_WA_3 (
	  .in1(D_rt_addr),
	  .in2(D_rd_addr),
	  .op(D_RegDst),
	  .out(D_WA3)
	);
	
	mux2_32 W_WD_3 (
    .in1(W_ALUret), 
    .in2(W_WD3),     
    .op(W_MemtoReg), 
    .out(WD3)
    );
	                             // GRF_stage D
	D_grf D_GRF (
    .pc(w_inst_addr), 
    .clk(clk), 
    .reset(reset), 
    .A1(D_rs_addr), 
    .A2(D_rt_addr), 
    .A3(W_A3), 
    .WD3(WD3), 
    .WE3(W_RegWrite), 
	 .Jalsave(W_Jalsave),
    .RD1(D_rs), 
    .RD2(D_rt),
	 .w_grf_addr(w_grf_addr),        //
	 .w_grf_wdata(w_grf_wdata)
    );
	 
	 assign w_grf_we = W_RegWrite;    //
	         //
	 
	                           // EXT_stage D
	 D_ext D_EXT (
    .imm(imm), 
    .extop(D_Extop), 
    .ret(D_sign_imm) 
    );
	                             // CMP_stage D
	 cmp D_CMP (
    .D_RD1(D_FW_rs), 
    .D_RD2(D_FW_rt), 
    .D_equal(D_equal), 
    .D_equal_0(D_equal_0), 
    .D_greater_0(D_greater_0)
    );
	                             // NPC_stage D
	 D_npc D_NPC (
	 .req(req),
	 .F_pc(F_pc),	
    .D_pc(D_pc),   
    .instr(D_instr), 
    .sign_imm(D_sign_imm), 
    .SrcA(D_FW_rs), 
	 .EPC(EPCOut),
    .equal(D_equal), 
	 .equal_0(D_equal_0),
	 .greater_0(D_greater_0),
    .beq(D_beq),
	 .bne(D_bne),
    .Jump(D_Jump), 
    .Jr(D_Jr), 
	 .eret(D_eret),
    .npc(npc)
    );
	 
	 // stage E    // 
	                            // pipeline REG_stage E
	 E_reg E_REG (
    .clk(clk), 
    .reset(reset), 
	 .req(req),
    .stall(stall),      
	 .D_pc(D_pc),
	 .D_instr(D_instr),
    .D_A3(D_WA3), 
    .D_RD1(D_FW_rs), 
    .D_RD2(D_FW_rt), 
	 .D_sign_imm(D_sign_imm),
	 .D_mf(D_mf),
	 .D_excCode(D_excCode),
	 .D_bd(D_bd),
	 .E_mf(E_mf),
	 .E_pc(E_pc),
	 .E_instr(E_instr),
    .E_A3(E_A3), 
    .E_RD1(E_rs), 
    .E_RD2(E_rt), 
	 .E_sign_imm(E_sign_imm),
	 .E_excCode_reg(E_excCode_reg),
	 .E_bd(E_bd)
    );
	                               // Control Unit_stage E
	 ctrl E_ctrl (
    .instr(E_instr),  
    .E_ALUctrl(E_ALUctrl), 
    .E_ALUSrc(E_ALUSrc),
	 .E_type(E_type),
	 .fwdst_addr(E_fwdst_addr),
	 .FW_Dsrc(E_FW_Dsrc),
	 .E_Tnew(E_Tnew),
	 .E_overflowAri(E_overflowAri),
	 .E_overflowDM(E_overflowDM),
	 .E_mtc0(E_mtc0)
    );
	 
	 splitter E_Instr_Splitter (
    .instr(E_instr), 
    .rs(E_rs_addr), 
    .rt(E_rt_addr),
	 .rd(E_rd_addr)
    );

	 
	 mux2_32 E_SrcB_1 (
		.in1(E_FW_rt), 
      .in2(E_sign_imm), 
      .op(E_ALUSrc), 
      .out(E_SrcB_a)
	 );
	                           // ALU_stage E
	E_alu E_ALU (
	 .E_overflowAri(E_overflowAri),
	 .E_overflowDM(E_overflowDM),
    .SrcA(E_FW_rs), 
    .SrcB(E_SrcB_a), 
    .ALUctrl(E_ALUctrl), 
    .ALUret(E_ALUret),
	 .E_excOv(E_excOv),
	 .E_excOvDM(E_excOvDM)
    );
	 
	 E_MD E_MD (
    .clk(clk), 
    .reset(reset),
	 .req(req),
    .rs(E_FW_rs), 
    .rt(E_SrcB_a), 
    .E_type(E_type), 
    .E_busy(E_busy), 
    .MDout(E_MDout)
    );
	 
	 // stage M    //
	                            // pipeline REG_stage M
	 M_reg M_REG (
    .clk(clk), 
    .reset(reset),
	 .req(req),
	 .E_pc(E_pc),
	 .E_instr(E_instr),
    .E_A3(E_A3), 
    .E_ALUret(E_ALUret),  
    .E_RD2(E_FW_rt), 
	 .E_sign_imm(E_sign_imm),
	 .E_MDout (E_MDout),
	 .E_mf(E_mf),
	 .E_excCode(E_excCode),
	 .E_excOvDM(E_excOvDM),
	 .E_bd(E_bd),
	 .M_mf(M_mf),
	 .M_pc(M_pc),         
	 .M_instr(M_instr),
    .M_A3(M_A3), 
    .M_ALUret(M_ALUret),      
    .M_RD2(M_rt),
	 .M_sign_imm(M_sign_imm),
	 .M_MDout(M_MDout),
	 .M_excCode_reg(M_excCode_reg),
	 .M_excOvDM(M_excOvDM),
	 .M_bd(M_bd)
    );
	 
	 assign m_inst_addr = M_pc;
	                               // Control Unit_stage M
	 ctrl M_ctrl (
    .instr(M_instr), 
    .M_MemWrite(M_MemWrite),
	 .M_Lctrl(M_Lctrl),
	 .fwdst_addr(M_fwdst_addr),
	 .FW_Dsrc(M_FW_Dsrc),
	 .M_Tnew(M_Tnew),
	 .M_load(M_load),
	 .M_store(M_store),
	 .M_mtc0(M_mtc0),
	 .M_eret(M_eret),
	 .M_mfc0(M_mfc0)
    );
	 
	 splitter M_Instr_Splitter (
    .instr(M_instr), 
    .rt(M_rt_addr),
	 .rd(M_rd_addr)
    );
 
	
	assign m_data_addr = M_ALUret;
	assign m_int_addr = M_ALUret;    //中断待写入地址
	
	assign Timer_WE = M_MemWrite & (!req) & (M_ALUret >= 32'h0000_7f00);
	
	                           
	M_BE M_BE (                            // 针对sb/sh/sw的字节使能信号
    .M_Lctrl(M_Lctrl), 
    .Addr(m_data_addr), 
    .M_MemWrite(M_MemWrite & (!req)),    
	 .M_FW_rt(M_FW_rt),
    .m_data_byteen(m_data_byteen),
	 .m_int_byteen(m_int_byteen),        //中断字节使能
	 .m_data_wdata(m_data_wdata)
    );
	 
	 
	 
	M_DMexc M_DMexc (                  //DM的异常判断处理
    .load(M_load), 
    .store(M_store), 
    .M_excOvDM(M_excOvDM), 
    .Addr(m_data_addr), 
    .M_Lctrl(M_Lctrl), 
    .M_excAdEL(M_excAdEL), 
    .M_excAdES(M_excAdES)
    ); 

	M_Lext M_LEXT (                        //针对lb/lh/lw读出数据的扩展
    .m_data_rdata(m_data_rdata), 
    .M_Lctrl(M_Lctrl), 
    .A(m_data_addr[1:0]), 
    .M_WD3(M_WD3)
    );
	 
	 CP0 M_CP0 (                           // CP0寄存器——M级
    .clk(clk), 
    .reset(reset), 
    .en(M_mtc0),     
    .CP0Add(M_rd_addr), 
    .CP0In(M_FW_rt), 
    .VPC(M_pc), 
    .BDIn(M_bd),      
    .ExcCodeIn(M_excCode), 
    .HWInt(HWInt),      
    .EXLClr(M_eret),    
	 
    .CP0Out(M_CP0Out),  
    .EPCOut(EPCOut),   
    .Req(req)           
    );
	 
	 
	 // stage W     //
	                              // pipeline REG_stage W
	 W_reg W_REG (
    .clk(clk), 
    .reset(reset),
    .req(req),	 
	 .M_pc(m_inst_addr),
	 .M_instr(M_instr),
    .M_A3(M_A3), 
    .M_WD3((M_ALUret >= 32'h0000_7f00) ? PerData : M_WD3),     
	 .M_ALUret(M_ALUret),
	 .M_sign_imm(M_sign_imm),
	 .M_MDout(M_MDout),
	 .M_mf(M_mf),
	 .M_mfc0(M_mfc0),
	 .M_CP0Out(M_CP0Out),
	 .W_pc(w_inst_addr),
	 .W_instr(W_instr),
    .W_A3(W_A3), 
    .W_WD3(W_WD3),
	 .W_ALUret(W_ALUret),
	 .W_sign_imm(W_sign_imm),
	 .W_MDout(W_MDout),
	 .W_CP0Out(W_CP0Out)
    );
	                            // Control Unit_stage W   
	ctrl W_ctrl (
    .instr(W_instr),  
    .W_RegWrite(W_RegWrite), 
	 .W_Jalsave(W_Jalsave), 
    .W_MemtoReg(W_MemtoReg),
	 .fwdst_addr(W_fwdst_addr),
	 .FW_Dsrc(W_FW_Dsrc)
    );


	// hazard   &&   stall    //
	assign E_FW_data = (E_FW_Dsrc == `sign_imm) ? E_sign_imm :  
						    (E_FW_Dsrc == `pc8) ? E_pc + 32'd8 :
						    32'b0;      
	                 					     
	assign M_FW_data = (M_FW_Dsrc == `ALUret ) ? M_ALUret : 
							 (M_FW_Dsrc == `MDout)   ? M_MDout  :
	                   (M_FW_Dsrc == `sign_imm) ? M_sign_imm :  
						    (M_FW_Dsrc == `pc8) ? m_inst_addr + 32'd8 :
						     32'b0;
							  
	assign W_FW_data = (W_FW_Dsrc == `ALUret ) ? W_ALUret :
                      (W_FW_Dsrc == `MDout)   ? W_MDout  :
	                   (W_FW_Dsrc == `sign_imm) ? W_sign_imm :  
						    (W_FW_Dsrc == `pc8) ? w_inst_addr + 32'd8 :
							 (W_FW_Dsrc == `DMout) ? W_WD3 :
							 (W_FW_Dsrc == `CP0) ? W_CP0Out :
						     32'b0;						  
  						 
	
	hazard Hazard (
	 .D_Tuse_rs(D_Tuse_rs),    // stall 
	 .D_Tuse_rt(D_Tuse_rt),
	 .E_Tnew(E_Tnew),
	 .M_Tnew(M_Tnew), 
	
    .D_rs_addr(D_rs_addr), 
    .D_rt_addr(D_rt_addr), 
    .D_rs(D_rs), 
    .D_rt(D_rt), 
    .E_rs_addr(E_rs_addr), 
    .E_rt_addr(E_rt_addr),
	 .E_rd_addr(E_rd_addr),	 
    .E_rs(E_rs), 
    .E_rt(E_rt),
	 .E_busy(E_busy),
    .M_rt_addr(M_rt_addr), 
	 .M_rd_addr(M_rd_addr),
    .M_rt(M_rt), 
	 
    .E_fwdst_addr(E_fwdst_addr), 
    .M_fwdst_addr(M_fwdst_addr), 
    .W_fwdst_addr(W_fwdst_addr), 
    .E_FW_data(E_FW_data),    
    .M_FW_data(M_FW_data), 
    .W_FW_data(W_FW_data), 
	 
	 .D_md(D_md),
	 .D_mf(D_mf),
	 .D_mt(D_mt),
	 .D_eret(D_eret),
	 .E_mtc0(E_mtc0),
	 .M_mtc0(M_mtc0),
	 
    .D_FW_rs(D_FW_rs),   // output
    .D_FW_rt(D_FW_rt), 
	 
    .E_FW_rs(E_FW_rs), 
    .E_FW_rt(E_FW_rt), 
	 
    .M_FW_rt(M_FW_rt),
	 
	 .stall(stall)
    );





endmodule
