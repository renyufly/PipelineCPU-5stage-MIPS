`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    22:18:40 10/30/2022 
// Design Name: 
// Module Name:    ext 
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
module D_ext(
	input [15:0] imm,
	input extop,
	output [31:0] ret
    );

	assign ret = (extop == 1'b0) ? {{16{1'b0}}, imm} :
					 (extop == 1'b1) ? {{16{imm[15]}}, imm} :
					32'b0 ;


endmodule
