`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Testbench for pll_test
//
// DUT : pll_test
//   sys_clk : 50 MHz (period 20 ns)
//   rst_n   : low active
//   clk_out : clk_out4 = 25 MHz (period 40 ns)
//
// PLL 配置 (clk_wiz_0, MMCM):
//   VCO     = 50MHz x 20 / 1 = 1000 MHz
//   clk_out1 = 1000 / 5  = 200 MHz
//   clk_out2 = 1000 / 10 = 100 MHz
//   clk_out3 = 1000 / 20 =  50 MHz
//   clk_out4 = 1000 / 40 =  25 MHz
//
// 仿真注意：
//   clk_out4 引出到端口 clk_out, 但没有任何触发器消费它,
//   综合时整个时钟网络会被优化掉 (FF=0)。仿真只看 PLL 行为。
//////////////////////////////////////////////////////////////////////////////////

module tb_pll_test;

    // ---------------------------------------------------------------
    // 信号声明
    // ---------------------------------------------------------------
    reg  sys_clk;
    reg  rst_n;
    wire clk_out;

    // 用于测量周期的辅助变量
    realtime t_rise_prev;
    realtime t_rise_cur;
    realtime period_meas;

    // ---------------------------------------------------------------
    // DUT 例化
    // ---------------------------------------------------------------
    pll_test u_dut (
        .sys_clk (sys_clk),
        .rst_n   (rst_n),
        .clk_out (clk_out)
    );

    // ---------------------------------------------------------------
    // 50 MHz 输入时钟: period 20 ns -> 半周期 10 ns
    // ---------------------------------------------------------------
    initial sys_clk = 1'b0;
    always #10 sys_clk = ~sys_clk;

    // ---------------------------------------------------------------
    // 复位与激励
    // ---------------------------------------------------------------
    initial begin
        // 初始化
        rst_n = 1'b0;

        // 打印表头
        $display("========================================================");
        $display(" PLL Testbench Start");
        $display(" input : sys_clk = 50 MHz  (period 20 ns)");
        $display(" expect: clk_out = 25 MHz  (period 40 ns)");
        $display("========================================================");

        // 保持复位一段时间 (PLL 需要时间锁定)
        #100;
        rst_n = 1'b1;
        $display("[%0t] rst_n released (high)", $time);

        // 等待 PLL 锁定
        //   MMCM 锁定通常需要几十~几百个输入时钟周期,
        //   这里给足 20 us 余量
        #20000;
        $display("[%0t] PLL should be locked now", $time);

        // 再跑一段观察输出
        #20000;

        $display("========================================================");
        $display(" PLL Testbench End");
        $display("========================================================");
        $finish;
    end

    // ---------------------------------------------------------------
    // 测量 clk_out 的实际周期
    // ---------------------------------------------------------------
    initial begin
        t_rise_prev = 0;
        t_rise_cur  = 0;
        period_meas = 0;

        // 跳过复位期间的第一个沿
        @(posedge clk_out);
        t_rise_prev = $realtime;

        // 测 5 个周期取平均
        repeat (5) begin
            @(posedge clk_out);
            t_rise_cur  = $realtime;
            period_meas = t_rise_cur - t_rise_prev;
            t_rise_prev = t_rise_cur;
            $display("[%0t] clk_out rising edge, measured period = %0.2f ns  (=> %0.2f MHz)",
                     $time, period_meas, 1000.0 / period_meas);
        end

        $display("--------------------------------------------------------");
        $display(" Average clk_out period = %0.2f ns", period_meas);
        $display(" Average clk_out freq   = %0.2f MHz", 1000.0/period_meas);
        $display("--------------------------------------------------------");
    end

    // ---------------------------------------------------------------
    // 监视关键信号变化 (可选, 便于看波形时对照)
    // ---------------------------------------------------------------
    initial begin
        $monitor("[%0t] rst_n=%b sys_clk=%b clk_out=%b",
                 $time, rst_n, sys_clk, clk_out);
    end

    // ---------------------------------------------------------------
    // 超时保护: 防止仿真卡死
    // ---------------------------------------------------------------
    initial begin
        #100000;
        $display("[%0t] TIMEOUT - simulation did not finish in 100 us", $time);
        $finish;
    end

endmodule
