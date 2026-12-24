`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/24/2026 11:21:21 AM
// Design Name: 
// Module Name: rom_test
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


module rom_test(
    input clk,
    input rst_n
    );
    reg[4:0] r_addr;
    wire[7:0] r_data;
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n)
            r_addr <= 5'b0;
        else
            r_addr <= r_addr + 1'b1;
    end
    rom_ip rom_ip_inst (
      .clka(clk),    // input wire clka
      .addra(r_addr),  // input wire [4 : 0] addra
      .douta(r_data)  // output wire [7 : 0] douta
    );
endmodule
