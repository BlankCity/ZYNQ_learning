`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: my_fifo
// Description: 自己设计的同步 FIFO（单时钟）
//   - 参数化：WIDTH 数据位宽，DEPTH 深度（必须为 2 的幂）
//   - 读写指针多 1 位，MSB 用于区分满/空
//   - 空时不能读，满时不能写
//   - 同步读：读出数据有 1 拍延迟
//   - 复用方式：和 IP 一样在顶层例化，可通过 #(.WIDTH(), .DEPTH()) 改参数
//////////////////////////////////////////////////////////////////////////////////

module my_fifo #(
    parameter WIDTH  = 8,
    parameter DEPTH  = 16,        // 必须是 2 的幂
    parameter ADDR_W = 4          // log2(DEPTH)，DEPTH=16 -> ADDR_W=4
)(
    input  wire             clk,
    input  wire             rst_n,
    input  wire             wr_en,
    input  wire [WIDTH-1:0] din,
    input  wire             rd_en,
    output reg  [WIDTH-1:0] dout,
    output wire             full,
    output wire             empty
);

    reg [WIDTH-1:0] mem [0:DEPTH-1];   // 存储数组，综合为 LUTRAM/BRAM
    reg [ADDR_W:0]  wr_ptr;            // 写指针，多 1 位
    reg [ADDR_W:0]  rd_ptr;            // 读指针，多 1 位

    // 空：两个指针完全相同
    assign empty = (wr_ptr == rd_ptr);

    // 满：低 ADDR_W 位相同、MSB 不同（指针绕了一圈）
    assign full  = (wr_ptr[ADDR_W] != rd_ptr[ADDR_W]) &&
                   (wr_ptr[ADDR_W-1:0] == rd_ptr[ADDR_W-1:0]);

    // 写逻辑
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            wr_ptr <= {(ADDR_W+1){1'b0}};
        else if (wr_en && !full) begin
            mem[wr_ptr[ADDR_W-1:0]] <= din;
            wr_ptr <= wr_ptr + 1'b1;
        end
    end

    // 读逻辑（同步读，1 拍延迟）
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rd_ptr <= {(ADDR_W+1){1'b0}};
            dout   <= {WIDTH{1'b0}};
        end
        else if (rd_en && !empty) begin
            dout   <= mem[rd_ptr[ADDR_W-1:0]];
            rd_ptr <= rd_ptr + 1'b1;
        end
    end

endmodule
