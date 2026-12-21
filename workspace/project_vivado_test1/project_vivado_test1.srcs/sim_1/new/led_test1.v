`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/09/2026 05:19:33 PM
// Design Name: 
// Module Name: led_test1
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



`timescale 1ns/1ps
module led_test1;
    reg  clk = 0, rst_n = 0;
    wire [3:0] led;
    led #(.LED_NUM(4), .CNT_MAX(3)) u_led (.sys_clk(clk), .rst_n(rst_n), .led(led));
    always #5 clk = ~clk;
    initial begin #20 rst_n = 1; #200 $finish; end
    initial $monitor("t=%0t  led=%b", $time, led);
endmodule