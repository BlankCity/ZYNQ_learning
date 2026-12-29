`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: async_fifo
// Description: 自己设计的异步 FIFO（双时钟）
//   - WIDTH 数据位宽，DEPTH 深度（必须为 2 的幂），ADDR_W = log2(DEPTH)
//   - wr_clk 写时钟域，rd_clk 读时钟域，两个时钟异步
//   - 指针用格雷码 + 两级触发器同步跨时钟域
//   - 满判断：写格雷指针高两位与同步来的读格雷指针高两位相反，其余位相同
//   - 空判断：读域同步来的写格雷指针 == 读格雷指针
//   - mem 双时钟读写，综合为简单双口 BRAM
//////////////////////////////////////////////////////////////////////////////////

module async_fifo #(
    parameter WIDTH  = 8,
    parameter DEPTH  = 16,        // 必须是 2 的幂
    parameter ADDR_W = 4          // log2(DEPTH)，DEPTH=16 -> ADDR_W=4
)(
    // 写时钟域
    input  wire             wr_clk,
    input  wire             wr_rst_n,
    input  wire             wr_en,
    input  wire [WIDTH-1:0] din,
    output wire             full,

    // 读时钟域
    input  wire             rd_clk,
    input  wire             rd_rst_n,
    input  wire             rd_en,
    output reg  [WIDTH-1:0] dout,
    output wire             empty
);

    (* ram_style = "block" *)
    reg [WIDTH-1:0] mem [0:DEPTH-1];   // 双时钟存储，综合为 BRAM

    reg [ADDR_W:0] wr_ptr_bin;         // 写二进制指针，多 1 位
    reg [ADDR_W:0] rd_ptr_bin;         // 读二进制指针，多 1 位
    reg [ADDR_W:0] wr_ptr_gray;        // 写格雷码指针
    reg [ADDR_W:0] rd_ptr_gray;        // 读格雷码指针

    // 跨时钟域两级同步寄存器
    reg [ADDR_W:0] rd_ptr_gray_sync1_wr;
    reg [ADDR_W:0] rd_ptr_gray_sync2_wr;
    reg [ADDR_W:0] wr_ptr_gray_sync1_rd;
    reg [ADDR_W:0] wr_ptr_gray_sync2_rd;

    // 次态指针（二进制 + 格雷码）
    wire [ADDR_W:0] wr_ptr_bin_next  = wr_ptr_bin + ((wr_en && !full)  ? {{ADDR_W{1'b0}}, 1'b1} : {(ADDR_W+1){1'b0}});
    wire [ADDR_W:0] rd_ptr_bin_next  = rd_ptr_bin + ((rd_en && !empty) ? {{ADDR_W{1'b0}}, 1'b1} : {(ADDR_W+1){1'b0}});
    wire [ADDR_W:0] wr_ptr_gray_next = wr_ptr_bin_next ^ (wr_ptr_bin_next >> 1);
    wire [ADDR_W:0] rd_ptr_gray_next = rd_ptr_bin_next ^ (rd_ptr_bin_next >> 1);

    // ---------------- 写时钟域 ----------------
    // 满：写格雷指针高两位与同步读格雷指针高两位相反，其余位相同
    assign full = (wr_ptr_gray[ADDR_W:ADDR_W-1] == ~rd_ptr_gray_sync2_wr[ADDR_W:ADDR_W-1]) &&
                  (wr_ptr_gray[ADDR_W-2:0] == rd_ptr_gray_sync2_wr[ADDR_W-2:0]);

    always @(posedge wr_clk or negedge wr_rst_n) begin
        if (!wr_rst_n) begin
            wr_ptr_bin  <= {(ADDR_W+1){1'b0}};
            wr_ptr_gray <= {(ADDR_W+1){1'b0}};
        end else begin
            wr_ptr_bin  <= wr_ptr_bin_next;
            wr_ptr_gray <= wr_ptr_gray_next;
        end
    end

    always @(posedge wr_clk) begin
        if (wr_en && !full)
            mem[wr_ptr_bin[ADDR_W-1:0]] <= din;
    end

    // 读指针同步到写时钟域
    always @(posedge wr_clk or negedge wr_rst_n) begin
        if (!wr_rst_n) begin
            rd_ptr_gray_sync1_wr <= {(ADDR_W+1){1'b0}};
            rd_ptr_gray_sync2_wr <= {(ADDR_W+1){1'b0}};
        end else begin
            rd_ptr_gray_sync1_wr <= rd_ptr_gray;
            rd_ptr_gray_sync2_wr <= rd_ptr_gray_sync1_wr;
        end
    end

    // ---------------- 读时钟域 ----------------
    // 空：同步写格雷指针 == 读格雷指针
    assign empty = (wr_ptr_gray_sync2_rd == rd_ptr_gray);

    always @(posedge rd_clk or negedge rd_rst_n) begin
        if (!rd_rst_n) begin
            rd_ptr_bin  <= {(ADDR_W+1){1'b0}};
            rd_ptr_gray <= {(ADDR_W+1){1'b0}};
        end else begin
            rd_ptr_bin  <= rd_ptr_bin_next;
            rd_ptr_gray <= rd_ptr_gray_next;
        end
    end

    always @(posedge rd_clk or negedge rd_rst_n) begin
        if (!rd_rst_n)
            dout <= {WIDTH{1'b0}};
        else if (rd_en && !empty)
            dout <= mem[rd_ptr_bin[ADDR_W-1:0]];
    end

    // 写指针同步到读时钟域
    always @(posedge rd_clk or negedge rd_rst_n) begin
        if (!rd_rst_n) begin
            wr_ptr_gray_sync1_rd <= {(ADDR_W+1){1'b0}};
            wr_ptr_gray_sync2_rd <= {(ADDR_W+1){1'b0}};
        end else begin
            wr_ptr_gray_sync1_rd <= wr_ptr_gray;
            wr_ptr_gray_sync2_rd <= wr_ptr_gray_sync1_rd;
        end
    end

endmodule
