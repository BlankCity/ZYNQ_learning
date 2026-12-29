`timescale 1ns / 1ps
module tb_async_fifo;
    localparam WIDTH=8, DEPTH=16, ADDR_W=4;

    reg wr_clk=0, rd_clk=0;
    reg wr_rst_n=0, rd_rst_n=0;
    reg wr_en=0, rd_en=0;
    reg [WIDTH-1:0] din=0;
    wire full, empty;
    wire [WIDTH-1:0] dout;

    always #10 wr_clk = ~wr_clk;   // 50MHz
    always #3.5 rd_clk = ~rd_clk;  // ~142.8MHz，故意非整数倍、异步

    async_fifo #(.WIDTH(WIDTH),.DEPTH(DEPTH),.ADDR_W(ADDR_W)) uut (
        .wr_clk(wr_clk),.wr_rst_n(wr_rst_n),.wr_en(wr_en),.din(din),.full(full),
        .rd_clk(rd_clk),.rd_rst_n(rd_rst_n),.rd_en(rd_en),.dout(dout),.empty(empty)
    );

    integer i, errors=0, rcnt=0;

    // 写端：写 100 个，数据 0..99
    initial begin
        #50; wr_rst_n=1; rd_rst_n=1;
        @(posedge wr_clk);
        for (i=0;i<100;i=i+1) begin
            wr_en = 1'b1;
            din = i[7:0];
            @(posedge wr_clk);
            while (full && wr_en) @(posedge wr_clk);
        end
        wr_en = 1'b0;
        $display("write done at %0t", $time);
        #2000;
        $display("rd count=%0d errors=%0d", rcnt, errors);
        if (errors==0 && rcnt==100) $display("RESULT: PASS");
        else $display("RESULT: FAIL rcnt=%0d err=%0d", rcnt, errors);
        $finish;
    end

    // 读端：持续读
    always @(posedge rd_clk) begin
        if (rd_rst_n) begin
            if (rd_en && !empty) begin
                // 此时 dout 对应上一拍发出读请求的数据
                if (dout !== rcnt[7:0]) begin
                    $display("DATA MISMATCH at %0t rcnt=%0d dout=%0d", $time, rcnt, dout);
                    errors = errors + 1;
                end
                rcnt = rcnt + 1;
            end
            rd_en <= !empty;
        end
    end
endmodule
