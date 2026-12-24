`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: fifo_test
// Description: 自己设计的同步 FIFO 测试顶层
//   - 例化 my_fifo（宽度 8，深度 16）
//   - 产生写/读使能、写数据
//   - 观察 full / empty / dout
//////////////////////////////////////////////////////////////////////////////////

module fifo_test(
    input  wire       clk,       // 50MHz
    input  wire       rst_n,     // 低有效
    output wire [7:0] dout_o,    // FIFO 读出数据
    output wire       full_o,
    output wire       empty_o,
    output wire       wr_en_o,
    output wire       rd_en_o
);

    localparam WIDTH  = 8;
    localparam DEPTH  = 16;
    localparam ADDR_W = 4;       // log2(16)

    // ------------------------------------------------------------
    // 内部控制信号
    // ------------------------------------------------------------
    reg  [WIDTH-1:0]  din;
    reg               wr_en;
    reg               rd_en;
    wire [WIDTH-1:0]  dout;
    wire              full;
    wire              empty;

    // 使用计数器产生节拍
    reg [7:0] cnt;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            cnt <= 8'd0;
        else
            cnt <= cnt + 1'b1;
    end

    // 前 16 拍：写（wr_en=1, rd_en=0），写入 1..16
    // 之后的 16 拍：读（rd_en=1, wr_en=0）
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            wr_en <= 1'b0;
            rd_en <= 1'b0;
            din   <= 8'd1;
        end
        else begin
            if (cnt < 8'd16) begin          // 写阶段
                wr_en <= 1'b1;
                rd_en <= 1'b0;
                if (!full)
                    din <= din + 1'b1;
            end
            else if (cnt < 8'd32) begin     // 读阶段
                wr_en <= 1'b0;
                rd_en <= 1'b1;
            end
            else begin
                wr_en <= 1'b0;
                rd_en <= 1'b0;
            end
        end
    end

    // ------------------------------------------------------------
    // 例化自己写的 FIFO
    // ------------------------------------------------------------
    my_fifo #(
        .WIDTH  (WIDTH),
        .DEPTH  (DEPTH),
        .ADDR_W (ADDR_W)
    ) u_my_fifo (
        .clk   (clk),
        .rst_n (rst_n),
        .wr_en (wr_en),
        .din   (din),
        .rd_en (rd_en),
        .dout  (dout),
        .full  (full),
        .empty (empty)
    );

    // ------------------------------------------------------------
    // 引出到顶层端口，便于仿真/上板观察
    // ------------------------------------------------------------
    assign dout_o  = dout;
    assign full_o  = full;
    assign empty_o = empty;
    assign wr_en_o = wr_en;
    assign rd_en_o = rd_en;

endmodule
