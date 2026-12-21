`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/10/2026 03:55:35 PM
// Design Name: 
// Module Name: pll_test
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module pll_test(
    input sys_clk,
    input rst_n,
    output clk_out
//system clock 50Mhz on board
//reset ,low active
//pll clock output J8_Pin3
);
wire locked;
/////////////////////PLL IP call////////////////////////////
clk_wiz_0 clk_wiz_0_inst
(// Clock in ports
    .clk_in1(sys_clk),
// IN 50Mhz
// Clock out ports
    .clk_out1(),
// OUT 200Mhz
    .clk_out2(),
// OUT 100Mhz
    .clk_out3(),
// OUT 50Mhz
    .clk_out4(clk_out),
// OUT 25Mhz
// Status and control signals
    .reset(~rst_n),
// pll reset, high-active
    .locked(locked));
// OUT
endmodule
