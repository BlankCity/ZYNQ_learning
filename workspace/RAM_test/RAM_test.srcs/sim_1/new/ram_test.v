`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Testbench for ram_test
//
// DUT : ram_test
//   clk   : 50 MHz (period 20 ns)
//   rst_n : low active
//
// 仿真观察内部信号（层级引用）:
//   u_dut.w_addr / w_data / wea / r_addr / r_data
//
// 注意:
//   clk 周期 20 ns，512 个写周期约 512*20 = 10.24 us，这里跑 20 us
//   以便看到写完 511 之后的状态
//////////////////////////////////////////////////////////////////////////////////

module tb_ram_test;
    reg clk;
    reg rst_n;
    ram_test u_dut(
        .clk(clk),
        .rst_n(rst_n)
    );
    initial clk = 1'b0;
    always #10 clk = ~clk;
    
    initial begin
        rst_n = 1'b0;
        #100 rst_n = 1'b1;
        #20000 $finish;
    end
    initial $display("w_addr=%0d", u_dut.w_addr);
endmodule
