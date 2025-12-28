`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    00:52:29 11/08/2022 
// Design Name: 
// Module Name:    cmp 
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
module cmp(
	 input [31:0] D_RD1,
	 input [31:0] D_RD2,
	 
	 output D_equal,
	 output D_equal_0,
	 output D_greater_0
    );

	assign D_equal = (D_RD1 == D_RD2);
	
	assign D_equal_0 = (D_RD1 == 32'b0);

	assign D_greater_0 = (!D_equal_0) && (~D_RD1[31]);


endmodule
