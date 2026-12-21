`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/09/2026 10:06:29 AM
// Design Name: 
// Module Name: led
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



module led #(
    parameter LED_NUM = 4,
    parameter CNT_MAX = 32'd49_999_999   // 50MHz→1s；100MHz 改 99_999_999
)(
    input  wire               sys_clk,
    input  wire               rst_n,
    (* MARK_DEBUG="true" *)output reg  [LED_NUM-1:0] led
);
    (* MARK_DEBUG="true" *)reg [31:0] timer_cnt;

    always @(posedge sys_clk or negedge rst_n) begin
        if (!rst_n) begin
            timer_cnt <= 32'd0;
            led <= {{(LED_NUM-1){1'b0}}, 1'b1};
        end
        else if (timer_cnt == CNT_MAX) begin
            timer_cnt <= 32'd0;
            led       <= {led[LED_NUM-2:0], led[LED_NUM-1]};  // 循环左移
        end
        else
            timer_cnt <= timer_cnt + 32'd1;
    end
  
//ila_0 ila_inst(
//    .clk(sys_clk),
//    .probe0(timer_cnt),
//    .probe1(led)
//);

endmodule

