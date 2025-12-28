`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////

/* [3:0] FW_Dsrc    */
`define ALUret     4'd1
`define sign_imm   4'd2
`define pc8        4'd3
`define DMout      4'd4
`define MDout      4'd5     // ³Ë³ý
`define CP0        4'd6

/* ExcCode  */
`define exc_AdEL 5'd4
`define exc_AdES 5'd5
`define exc_Syscall 5'd8
`define exc_RI 5'd10
`define exc_Ov 5'd12

