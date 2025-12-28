`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
`include "constant.v"

module mips(
    input clk,
    input reset
    );
	
	// control signals    //
	wire [2:0] E_ALUctrl;
	wire D_Extop, D_RegDst, D_Branch, D_Jump, D_Jr, E_ALUSrc, M_MemWrite, W_RegWrite, W_Jalsave, W_MemtoReg;
	wire [1:0] M_Lctrl;
	// hazard signals     //
	wire [4:0] D_rs_addr, D_rt_addr, D_rd_addr, E_rs_addr, E_rt_addr, M_rt_addr; 
	wire [4:0] E_fwdst_addr, M_fwdst_addr, W_fwdst_addr;
	wire [31:0] D_rs, D_rt, E_rs, E_rt, M_rt;
	wire [31:0] E_FW_data, M_FW_data, W_FW_data;
	wire [31:0] D_FW_rs, D_FW_rt, E_FW_rs, E_FW_rt, M_FW_rt;
	wire [3:0] E_FW_Dsrc, M_FW_Dsrc, W_FW_Dsrc; 
	
	/* stall   */
	wire [3:0] D_Tuse_rs, D_Tuse_rt, E_Tnew, M_Tnew; 
	wire stall;
	
	//
	wire [31:0] npc, F_instr,F_pc, WD3, D_instr, D_pc, D_sign_imm; 
	wire [31:0] E_pc, E_instr, E_sign_imm, E_SrcB_a, E_ALUret, E_RD1, E_RD2, E_WD3; 
	wire [31:0] M_pc, M_instr, M_sign_imm,	M_RD2, M_WD3, M_ALUret;
	wire [31:0] W_pc, W_instr, W_ALUret, W_sign_imm, W_WD3;  
					   
	wire [4:0] D_WA3, WA3, E_A3, M_A3, W_A3;
	wire [5:0] op, func;
	wire [15:0] imm;
	wire D_equal, D_equal_0, D_greater_0;



   // stage F    //

	F_ifu F_IFU (
    .npc(npc), 
    .clk(clk), 
    .reset(reset), 
	 .stall(stall),
    .pc(F_pc), 
    .instr(F_instr)
    );
	  
	// stage D     //
	                           // pipeline Reg_stage D
	D_reg D_REG (
	 .clk(clk),
	 .reset(reset),
	 .stall(stall),    
	 .F_instr(F_instr),
	 .F_pc(F_pc),
	 .D_instr(D_instr),
	 .D_pc(D_pc)
	);	
	                          // Control Unit_stage D
	ctrl D_ctrl (
    .instr(D_instr), 
    .D_equal(D_equal), 
    .D_equal_0(D_equal_0), 
    .D_greater_0(D_greater_0), 
    .D_Extop(D_Extop), 
    .D_RegDst(D_RegDst), 
    .D_Branch(D_Branch), 
    .D_Jump(D_Jump),  
    .D_Jr(D_Jr),
	 .D_Tuse_rs(D_Tuse_rs),
	 .D_Tuse_rt(D_Tuse_rt)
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
    .pc(W_pc), 
    .clk(clk), 
    .reset(reset), 
    .A1(D_rs_addr), 
    .A2(D_rt_addr), 
    .A3(W_A3), 
    .WD3(WD3), 
    .WE3(W_RegWrite), 
	 .Jalsave(W_Jalsave),
    .RD1(D_rs), 
    .RD2(D_rt)
    );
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
	 .F_pc(F_pc),	
    .D_pc(D_pc),   
    .instr(D_instr), 
    .sign_imm(D_sign_imm), 
    .SrcA(D_FW_rs), 
    .zero(D_equal), 
    .Branch(D_Branch), 
    .Jump(D_Jump), 
    .Jr(D_Jr), 
    .npc(npc)
    );
	 
	 // stage E    // 
	                            // pipeline REG_stage E
	 E_reg E_REG (
    .clk(clk), 
    .reset(reset), 
    .stall(stall),      
	 .D_pc(D_pc),
	 .D_instr(D_instr),
    .D_A3(D_WA3), 
    .D_RD1(D_FW_rs), 
    .D_RD2(D_FW_rt), 
	 .D_sign_imm(D_sign_imm),
	 .E_pc(E_pc),
	 .E_instr(E_instr),
    .E_A3(E_A3), 
    .E_RD1(E_rs), 
    .E_RD2(E_rt), 
	 .E_sign_imm(E_sign_imm)
    );
	                               // Control Unit_stage E
	 ctrl E_ctrl (
    .instr(E_instr),  
    .E_ALUctrl(E_ALUctrl), 
    .E_ALUSrc(E_ALUSrc),
	 .fwdst_addr(E_fwdst_addr),
	 .FW_Dsrc(E_FW_Dsrc),
	 .E_Tnew(E_Tnew)
    );
	 
	 splitter E_Instr_Splitter (
    .instr(E_instr), 
    .rs(E_rs_addr), 
    .rt(E_rt_addr)
    );

	 
	 mux2_32 E_SrcB_1 (
		.in1(E_FW_rt), 
      .in2(E_sign_imm), 
      .op(E_ALUSrc), 
      .out(E_SrcB_a)
	 );
	                           // ALU_stage E
	E_alu E_ALU (
    .SrcA(E_FW_rs), 
    .SrcB(E_SrcB_a), 
    .ALUctrl(E_ALUctrl), 
    .ALUret(E_ALUret)
    );
	 
	 // stage M    //
	                            // pipeline REG_stage M
	 M_reg M_REG (
    .clk(clk), 
    .reset(reset), 
	 .E_pc(E_pc),
	 .E_instr(E_instr),
    .E_A3(E_A3), 
    .E_ALUret(E_ALUret),  
    .E_RD2(E_FW_rt), 
	 .E_sign_imm(E_sign_imm),
	 .M_pc(M_pc),
	 .M_instr(M_instr),
    .M_A3(M_A3), 
    .M_ALUret(M_ALUret), 
    .M_RD2(M_rt),
	 .M_sign_imm(M_sign_imm)
    );
	                               // Control Unit_stage M
	 ctrl M_ctrl (
    .instr(M_instr), 
    .M_MemWrite(M_MemWrite),
	 .M_Lctrl(M_Lctrl),
	 .fwdst_addr(M_fwdst_addr),
	 .FW_Dsrc(M_FW_Dsrc),
	 .M_Tnew(M_Tnew)
    );
	 
	 splitter M_Instr_Splitter (
    .instr(M_instr), 
    .rt(M_rt_addr)
    );
 
	                             // DM_stage M
	M_dm M_DM (
    .pc(M_pc), 
    .clk(clk), 
    .reset(reset), 
    .WE(M_MemWrite),
	 .M_Lctrl(M_Lctrl),
    .A(M_ALUret), 
    .D(M_FW_rt), 
    .ret(M_WD3)
    );
	 
	 // stage W     //
	                              // pipeline REG_stage W
	 W_reg W_REG (
    .clk(clk), 
    .reset(reset), 
	 .M_pc(M_pc),
	 .M_instr(M_instr),
    .M_A3(M_A3), 
    .M_WD3(M_WD3), 
	 .M_ALUret(M_ALUret),
	 .M_sign_imm(M_sign_imm),
	 .W_pc(W_pc),
	 .W_instr(W_instr),
    .W_A3(W_A3), 
    .W_WD3(W_WD3),
	 .W_ALUret(W_ALUret),
	 .W_sign_imm(W_sign_imm)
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
	                   (M_FW_Dsrc == `sign_imm) ? M_sign_imm :  
						    (M_FW_Dsrc == `pc8) ? M_pc + 32'd8 :
						     32'b0;
							  
	assign W_FW_data = (W_FW_Dsrc == `ALUret ) ? W_ALUret :          
	                   (W_FW_Dsrc == `sign_imm) ? W_sign_imm :  
						    (W_FW_Dsrc == `pc8) ? W_pc + 32'd8 :
							 (W_FW_Dsrc == `DMout) ? W_WD3 :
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
    .E_rs(E_rs), 
    .E_rt(E_rt), 
    .M_rt_addr(M_rt_addr), 
    .M_rt(M_rt), 
	 
    .E_fwdst_addr(E_fwdst_addr), 
    .M_fwdst_addr(M_fwdst_addr), 
    .W_fwdst_addr(W_fwdst_addr), 
    .E_FW_data(E_FW_data),    
    .M_FW_data(M_FW_data), 
    .W_FW_data(W_FW_data), 
	 
    .D_FW_rs(D_FW_rs),   // output
    .D_FW_rt(D_FW_rt), 
	 
    .E_FW_rs(E_FW_rs), 
    .E_FW_rt(E_FW_rt), 
	 
    .M_FW_rt(M_FW_rt),
	 
	 .stall(stall)
    );






endmodule
