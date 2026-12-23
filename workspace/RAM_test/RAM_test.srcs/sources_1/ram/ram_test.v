`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: ram_test
// Description: Block RAM 读写测试
//   - PORTA 写：上电后逐地址写入 512 个数据（addr 0~511，data 1~512）
//   - PORTB 读：写开始后循环读地址 0~511
//   - ILA 抓 r_data / r_addr 波形
//////////////////////////////////////////////////////////////////////////////////

module ram_test(
    input  clk,      // 50MHz
    input  rst_n     // 低电平有效复位
);

    //-----------------------------------------------------------
    // 信号声明
    //-----------------------------------------------------------
    reg  [8:0]  w_addr;   // RAM PORTA 写地址（0~511）
    reg  [15:0] w_data;   // RAM PORTA 写数据
    reg         wea;      // RAM PORTA 写使能
    reg  [8:0]  r_addr;   // RAM PORTB 读地址
    wire [15:0] r_data;   // RAM PORTB 读数据

    //-----------------------------------------------------------
    // 产生 RAM PORTB 读地址
    //-----------------------------------------------------------
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) 
            r_addr <= 9'd0;
        else if(|w_addr)
            r_addr <= r_addr + 1'b1;
        else
            r_addr <= 9'd0;
    end

    //-----------------------------------------------------------
    // 产生 RAM PORTA 写使能
    //-----------------------------------------------------------
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n)
            wea <= 1'd0;
        else if(&w_addr)
            wea <= 1'd0;
        else
            wea <= 1'b1;
    end
    //-----------------------------------------------------------
    // 产生 RAM PORTA 写入的地址及数据
    //-----------------------------------------------------------
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) 
            begin
                w_addr <= 9'd0;
                w_data <= 16'b1;
            end
        else if(wea && !(&w_addr))
            begin
                w_addr <= w_addr + 1'b1;
                w_data <= w_data + 1'b1;
            end
    end
    //-----------------------------------------------------------
    // 实例化 RAM IP（Simple Dual Port RAM: A 口写，B 口读）
    //-----------------------------------------------------------
    ram_ip ram_ip_inst(
        .clka(clk),    // input wire clka
        .wea(wea),      // input wire [0 : 0] wea
        .addra(w_addr),  // input wire [8 : 0] addra
        .dina(w_data),    // input wire [15 : 0] dina
        .clkb(clk),    // input wire clkb
        .addrb(r_addr),  // input wire [8 : 0] addrb
        .doutb(r_data)  // output wire [15 : 0] doutb
    );
    //-----------------------------------------------------------
    // 实例化 ILA 逻辑分析仪
    //-----------------------------------------------------------
    ila ila_inst(
        .clk(clk), // input wire clk
        .probe0(w_addr), // input wire [8:0]  probe0  
        .probe1(w_data), // input wire [15:0]  probe1 
        .probe2(wea), // input wire [0:0]  probe2 
        .probe3(r_addr), // input wire [8:0]  probe3 
        .probe4(r_data) // input wire [15:0]  probe4
    );

endmodule
