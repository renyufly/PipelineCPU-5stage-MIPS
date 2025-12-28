`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    11:08:22 11/11/2022 
// Design Name: 
// Module Name:    hazard 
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
module hazard(	 
	 input [3:0] D_Tuse_rs,    // stall 
	 input [3:0] D_Tuse_rt,
	 input [3:0] E_Tnew,
	 input [3:0] M_Tnew,  

	 input [4:0] D_rs_addr,  // stage D__rs、rt
	 input [4:0] D_rt_addr,
	 input [31:0] D_rs,
	 input [31:0] D_rt,
	 
	 input [4:0] E_rs_addr,  // stage E__rs、rt
	 input [4:0] E_rt_addr,
	 input [4:0] E_rd_addr,
	 input [31:0] E_rs,
	 input [31:0] E_rt,
	 input E_busy,
	   
	 input [4:0] M_rt_addr,  // stage M__rs、rt
	 input [4:0] M_rd_addr,
	 input [31:0] M_rt,
	 
	 input [4:0] E_fwdst_addr,       //转发寄存器地址
	 input [4:0] M_fwdst_addr,
	 input [4:0] W_fwdst_addr,
	 
	 input [31:0] E_FW_data,    // 转发数据
	 input [31:0] M_FW_data,
	 input [31:0] W_FW_data,
	 
	 input D_md,                //
	 input D_mf,
	 input D_mt,
	 input D_eret,
	 input E_mtc0,
	 input M_mtc0,
	 
	 output [31:0] D_FW_rs,   // stage D
	 output [31:0] D_FW_rt,
	 
	 output [31:0] E_FW_rs,   // stage E
	 output [31:0] E_FW_rt,
	 
	 output [31:0] M_FW_rt,    // stage M
	 
	 output stall           // stall signal
    );	 
	// 实现“无脑转发”
	// stage D
	assign D_FW_rs =  (D_rs_addr == 5'b0) ? 32'b0 :             // $0要特殊考虑
                     (D_rs_addr == E_fwdst_addr) ? E_FW_data :
                     (D_rs_addr == M_fwdst_addr) ? M_FW_data :        // W与D内部转发
                     D_rs;
                            
   assign D_FW_rt = (D_rt_addr == 5'b0) ? 32'b0 :
                    (D_rt_addr == E_fwdst_addr) ? E_FW_data :
                    (D_rt_addr == M_fwdst_addr) ? M_FW_data :
                    D_rt;
                            
	// stage E
	assign E_FW_rs =  (E_rs_addr == 5'b0) ? 32'b0 :             // $0要特殊考虑                 
                     (E_rs_addr == M_fwdst_addr) ? M_FW_data :
							(E_rs_addr == W_fwdst_addr) ? W_FW_data :
                     E_rs;
                            
   assign E_FW_rt = (E_rt_addr == 5'b0) ? 32'b0 :
                    (E_rt_addr == M_fwdst_addr) ? M_FW_data :
						  (E_rt_addr == W_fwdst_addr) ? W_FW_data :
                    E_rt;

	// stage M                        
   assign M_FW_rt = (M_rt_addr == 5'b0) ? 32'b0 :
						  (M_rt_addr == W_fwdst_addr) ? W_FW_data :
                    M_rt;
		
	// stall
	wire E_stall_rs, M_stall_rs, stall_rs, E_stall_rt, M_stall_rt, stall_rt;
	wire stall_MD, stall_eret;
	
	assign E_stall_rs = ((D_Tuse_rs < E_Tnew) && (D_rs_addr != 5'd0) && (D_rs_addr == E_fwdst_addr));
	assign M_stall_rs = ((D_Tuse_rs < M_Tnew) && (D_rs_addr != 5'd0) && (D_rs_addr == M_fwdst_addr));
	assign stall_rs = E_stall_rs | M_stall_rs;
	
	assign E_stall_rt = ((D_Tuse_rt < E_Tnew) && (D_rt_addr != 5'd0) && (D_rt_addr == E_fwdst_addr));
	assign M_stall_rt = ((D_Tuse_rt < M_Tnew) && (D_rt_addr != 5'd0) && (D_rt_addr == M_fwdst_addr));
	assign stall_rt = E_stall_rt | M_stall_rt;
	
	assign stall_MD = (E_busy) && (D_md | D_mf | D_mt);
	
	assign stall_eret = D_eret & ((E_mtc0 & (E_rd_addr == 5'd14)) || (M_mtc0 & (M_rd_addr == 5'd14)));
	
	assign stall = stall_rs | stall_rt | stall_MD | stall_eret;



endmodule
