# ZYNQ 学习问答笔记

> 本文件由问答实时整理更新。每提一个问题，答案会归档到这里。
> 最近更新：2026-12-29

---

## 目录

- [问题索引](#问题索引)
- [笔记正文](#笔记正文)

---

## 问题索引

| # | 问题 | 分类 | 日期 |
|---|------|------|------|
| Q1 | input 只能是 wire 型吗？wire 不加位宽是否只表示一根线、只有 0/1？ | Verilog 语法 | 2026-12-09 |
| Q2 | net 是什么？和 reg 的区别？tri / wand / wor 是什么？logic 是什么？ | Verilog 语法 | 2026-12-09 |
| Q3 | 审阅我的流水灯代码（led 模块）：`led[0] <= ~led[0]` 有问题吗？ | Verilog 语法 | 2026-12-09 |
| Q4 | Vivado 综合后 Device 图是什么？为什么我的逻辑全没了？ | Vivado 工具链 | 2026-12-09 |
| Q5 | 重新综合后的 Device 图怎么看？我的逻辑在图里哪个位置？ | Vivado 工具链 | 2026-12-09 |
| Q6 | 实现后的 Device 图出现青蓝色点阵是什么？为什么这么大？ | Vivado 工具链 | 2026-12-09 |
| Q7 | 图中的 X0Y1 等名字代表什么意思？ | Vivado 工具链 | 2026-12-09 |
| Q8 | Setup Debug 里 DRIVER Cell 是什么？为什么我是 Multiple 不是 FDRE？ | Vivado 工具链 | 2026-12-10 |
| Q9 | 教程代码 `led <= ~led` 和我的差异？为什么 timer_cnt 我显示 LUT、教程是 FDRE？ | Verilog 语法 | 2026-12-10 |
| Q10 | CMT 的输入 BUFR、IBUFG、BUFG、GT、BUFH 分别是什么意思？ | 时钟资源 | 2026-12-10 |
| Q11 | FPGA 内部集成的 PLL 是硬核还是逻辑实现？调用 PLL IP 是配置硬核吗？ | 时钟资源 | 2026-12-10 |
| Q12 | IP 是什么？IP 和硬核、软核的关系？ | Vivado 工具链 | 2026-12-10 |
| Q13 | 生成 PLL IP 后弹窗 "output products previously generated and up-to-date" 是什么意思？ | Vivado 工具链 | 2026-12-10 |
| Q14 | Timing Constraints Wizard 里 Primary Clocks 为什么没有 sys_clk？ | 时序约束 | 2026-12-10 |
| Q15 | 用 Wizard 也没扫出 sys_clk，教程却能扫出来，为什么？ | 时序约束 | 2026-12-10 |
| Q16 | 写一个 PLL testbench 并验证 clk_out4 频率 | 仿真 | 2026-12-11 |
| Q17 | module、例化是什么意思？分析 ram_test 代码 | Verilog 语法 | 2026-12-21 |
| Q18 | 例化之前的控制代码是怎么设计出来的？思路是什么？ | Verilog 语法 | 2026-12-21 |
| Q19 | 用了 IP 之后怎么知道怎么例化？端口从哪看？ | Vivado 工具链 | 2026-12-23 |
| Q20 | RAM_test 的 testbench 怎么写？仿真能看到哪些信号？ | 仿真 | 2026-12-23 |
| Q21 | testbench 的语法有哪些？通用模板 | 仿真 | 2026-12-24 |
| Q22 | 时序约束和引脚约束是什么？怎么写？ | 时序约束 | 2026-12-24 |
| Q23 | 怎么自己设计 FIFO 并像 IP 一样例化？多文件层级怎么组织？ | Verilog 语法 | 2026-12-24 |
| Q24 | RAM IP 和 `reg [W-1:0] mem [0:D-1]` 有什么区别？为什么数组是 `[0:DEPTH-1]` 不是 `[DEPTH-1:0]`？ | Verilog 语法 | 2026-12-25 |
| Q25 | AXI 的 outstanding 是什么？怎么测线路延迟？outstanding 怎么配？ | AXI 协议 | 2026-12-28 |
| Q26 | 同步 FIFO 和异步 FIFO 的区别？怎么自己设计一个异步 FIFO 作为 IP 用在项目里？ | 接口/FIFO | 2026-12-29 |
| Q27 | 同步 FIFO 和异步 FIFO 的设计思路是什么？怎么培养硬件/IC 设计思维？ | 设计方法学 | 2026-12-29 |

---

## 笔记正文

### Q1. input 只能是 wire 型吗？wire 不加位宽是否只表示一根线、只有 0/1？

**结论**

| 问题 | 答案 |
|---|---|
| input 只能是 wire 型吗？ | Verilog 里是（准确说是 net 类型，`wire` 是默认值）。`input wire a` 合法，`input reg a` 报错 |
| wire 不加 `[n:0]` 就只有一根线？ | 对，1 bit |
| 那就只能表示 0 和 1？ | 不对，是 4 态：`0`、`1`、`x`、`z` |

**1. 端口类型规则**

| 方向 | 允许的类型 | 示例 |
|---|---|---|
| `input` | 只能是 net（默认 `wire`） | `input wire a` ✅ / `input reg a` ❌ |
| `output` | net 或 reg 都行 | `output wire y` / `output reg y` ✅ |
| `inout` | 只能是 net | `inout wire d` ✅ / `inout reg d` ❌ |

严格说不是"只能是 wire"，而是"只能是 net 类型"（`tri`、`wand`、`wor` 等也是 net），只是平时几乎只用 `wire`。

**为什么 input 不能是 reg？** reg 是过程赋值变量，要有 always/initial 给它赋值；而 input 的值从模块外部灌入，模块内部只能读、不能驱动。允许 input 是 reg 会导致语义冲突。

```verilog
module m (
    input  wire [7:0] a,   // ✅
    input        [7:0] b,   // ✅ 不写 wire 默认就是 wire
    output reg   [7:0] y    // ✅ 输出要进 always 就必须 reg
);
    always @(*) y = a + b;
endmodule
```

**2. wire 的位宽**

```verilog
wire a;          // 1 bit
wire [0:0] a;    // 也是 1 bit（写 [0:0] 无意义）
wire [7:0] a;    // 8 bit，本质是 8 根线捆成一根总线
```

不加位宽 = 1 bit = 一根线。经典坑：端口忘写 `[7:0]`，综合工具不报错，默默按 1 bit 处理，高 7 位被截掉，仿真才发现数据不对。

**3. 一根线是 4 态，不是 2 态**

| 值 | 含义 |
|---|---|
| `0` | 低电平 |
| `1` | 高电平 |
| `x` | 未知/不定态（多驱动冲突、未初始化、仿真初期） |
| `z` | 高阻（这根线没有任何驱动器） |

```verilog
wire a;         // 悬空没驱动 → 值是 z，不是 0
wire b = 1'b1;
wire d;
assign d = a;   // d 跟着 a 变 z
```

- 看到 `z`：通常意味着"这个信号没人驱动"
- 看到 `x`：通常意味着"多个源抢着驱动"或"读了没赋过值的 reg"

补充：SystemVerilog 的 `bit` 类型才是真正的 2 态（只有 0/1），`logic` 仍是 4 态。

**4. wire 和 reg 的本质区别（最重要）**

区别是"赋值方式"，不是"综合成什么电路"：

- `wire`：用 `assign` 连续赋值，或由模块输出驱动 —— 表达"连接关系"
- `reg`：在 `always`/`initial` 里过程赋值 —— 表达"在这个块里给它赋值"

综合工具看的是逻辑行为，不是关键字：

```verilog
// 两种写法综合出完全一样的电路（都是与门）
wire y;  assign y = a & b;

reg  y;  always @(*) y = a & b;

// 这里 reg 才真的变成触发器
reg q;
always @(posedge clk) q <= d;
```

所以"reg 就是寄存器"是错的：`always @(posedge clk)` 里的 reg 才是触发器，`always @(*)` 里的 reg 只是组合逻辑。

**5. SystemVerilog 简化写法**

```systemverilog
module m (
    input  logic [7:0] a,
    output logic [7:0] y
);
```

`logic` 一个关键字通吃 wire/reg 的角色（除多驱动场景仍需 wire），综合结果与 Verilog 等价。

---

### Q2. net 是什么？和 reg 的区别？tri / wand / wor 是什么？logic 是什么？

**1. net 是什么**

net 是 Verilog 对"物理导线"的建模：不是存储单元，而是一个**连接节点**。可以有多个驱动源，值由所有驱动源按**解析函数（resolution function）**共同决定。net **没有记忆**，永远等于"当前所有驱动器解析后的结果"；驱动消失（变 `z`）它立刻也变 `z`。

`wire` 是 net 家族的默认成员，日常可当同义词。

谁能驱动 net：`assign` 连续赋值、门级原语（`and`/`buf`/`not`）、模块 output 端口、`inout` 双向端口。

```verilog
wire y;
assign y = a & b;   // a/b 一变 y 立刻跟着变，无记忆
```

**2. net vs reg 对比**

| | **net（wire）** | **reg** |
|---|---|---|
| 本质 | 连接节点 / 导线模型 | 变量 / 存储单元 |
| 赋值方式 | `assign`、门原语、端口驱动（连续赋值） | `always`/`initial`（过程赋值） |
| 是否有记忆 | 无 | 有，保持上次值直到下次赋值 |
| 多驱动 | 允许，按解析函数合并 | 不允许 |
| input/inout | ✅ | ❌ |
| output | ✅ | ✅ |
| 典型用途 | 连线、组合逻辑输出、三态总线 | always 块里的中间变量、时序逻辑 |

区别来源：net 被动跟随（数据流驱动），reg 主动保持（事件触发更新）。**但综合成什么电路由行为决定，不由关键字决定**：

```verilog
reg y;  always @(*) y = a & b;          // 综合 = 与门
reg q;  always @(posedge clk) q <= d;   // 综合 = 触发器
```

**3. net 家族全名单**

| 类型 | 含义 | 可综合 |
|---|---|---|
| `wire` | 普通导线 | ✅ |
| `tri` | wire 同义词，暗示三态总线 | ✅ |
| `wand` (=`triand`) | 线与：多驱动结果 = AND | ❌ 基本不可综合 |
| `wor` (=`trior`) | 线或：多驱动结果 = OR | ❌ 基本不可综合 |
| `tri0`/`tri1` | 带下拉/上拉电阻，无驱动默认 0/1 | 一般不可 |
| `supply0`/`supply1` | 电源/地常量 | ❌ |
| `trireg` | 电荷存储，驱动断开时保持最后值（纯仿真） | ❌ |
| `uwire`（SV） | 只允许一个驱动，多驱动直接编译报错 | ✅ |

- **`tri`**：和 wire 完全等价，纯文档性质别名，看到就知道"这是三态总线"
- **`wand`/`wor`**：普通 wire 多驱动冲突（0 vs 1）得 `x`，而 wand/wor 按 AND/OR 合并；物理上对应开漏+上拉总线，但 **FPGA 内部布线不支持**，Vivado 会报错，只在仿真/ASIC 建模里出现
- **普通 wire 多驱动解析表**：0+0=0，1+1=1，0+1=**x**，0+z=0，1+z=1，z+z=z

**4. logic（SystemVerilog 引入）**

`logic` 统一 wire 和 reg 的关键字，本质是 **4 态变量**，但既能像 reg 在 always 里赋值，也能像 wire 被 `assign` 驱动。

```systemverilog
module m (
    input  logic [7:0] a,
    output logic [7:0] y
);
    logic [7:0] tmp;
    assign tmp = a + 1;              // ✅
endmodule

logic q;
always_ff @(posedge clk) q <= d;     // ✅
```

**关键限制（必记）**：

1. 不能多驱动（两个 assign 驱动同一 logic，综合报错）
2. 不能同时被 assign 和 always 驱动
3. 三态总线 / `inout` 端口必须用 `wire`

```systemverilog
wire bus;   // ✅ 双向/多驱动场景必须 wire
```

**为什么推荐 logic**：端口和内部信号一律 logic 不再纠结 wire/reg；配合 `always_comb`/`always_ff`，工具会检查意图（如 always_ff 里写组合逻辑、always_comb 漏敏感信号都会报警）。

**5. 实操三条**

1. 端口/连线 → `wire`
2. always 里的信号 → `reg`（Verilog）或 `logic`（SV）
3. 双向/三态/多驱动 → 必须 `wire`；`tri`/`wand`/`wor`/`trireg`/`supply` 在 FPGA 里基本用不上

**推荐加一行**：

```verilog
`default_nettype none
```

让忘声明的信号直接报错，而不是默默生成 1 bit 隐式 wire——防住位宽写错和信号名拼错。

---

### Q3. 审阅流水灯代码：`led[0] <= ~led[0]` 有什么问题？

**原始代码**

```verilog
module led#(parameter LED_NUM = 4)(
    input sys_clk, input rst_n,
    output reg [LED_NUM - 1:0] led
);
reg [31:0] timer_cnt;
always@(posedge sys_clk or negedge rst_n) begin
    if(!rst_n) begin
        led <= 4'd0;  timer_cnt <= 32'd0;
    end
    else if(timer_cnt >= 32'd49_999_999) begin
        timer_cnt <= 32'd0;
        led[0] <= ~led[0];
        for(integer i = 1; i < 4; i = i + 1) led[i] <= led[i-1];
    end
    else timer_cnt <= timer_cnt + 32'd1;
end
endmodule
```

**结论**：骨架正确（异步复位、计数器分频、时钟沿非阻塞赋值都对），但有 1 个真逻辑 bug + 3 个工程问题。

| # | 位置 | 严重度 | 问题 |
|---|---|---|---|
| ① | `led[0] <= ~led[0]` | 🔴 逻辑错 | 多个 LED 下跑不出流水灯，进 `0101↔1010` 死循环 |
| ② | `4'd0`、`i < 4` | 🟡 参数失效 | 声明了 `LED_NUM` 却硬编码 4 |
| ③ | `for(integer i=1;...)` | 🟡 语法兼容 | SystemVerilog 写法，Verilog-2001 报错 |
| ④ | `4'd0` 位宽 | 🟢 风格 | 位宽写死 |

**问题① 核心 bug**

流水灯的新输入位应该是"从另一端移出去的那一位"`led[LED_NUM-1]`，不是 `~led[0]`。实际序列（初值 0001）：

| 时刻 | led |
|---|---|
| 初始 | 0001 |
| 1s | 0010 |
| 2s | 0101 ← 跑偏 |
| 3s | 1010 |
| 4s | 0101 死循环 |

原因：`~led[0]` 把"原值"和"取反值"同时留在链里，叠加成 `0101/1010` 稳定振荡。对 1 个 LED 恰好有效（两秒闪烁），多个 LED 就错。

正确写法（循环左移，最高位绕回最低位）：

```verilog
led <= {led[LED_NUM-2:0], led[LED_NUM-1]};   // 0001→0010→0100→1000→0001
```

**问题② 参数硬编码**

```verilog
led <= 4'd0;                          // 写死 4
for (integer i = 1; i < 4; ...)       // 写死 4
```

实例化 `led #(.LED_NUM(8))` 时端口变 8 位，但复位和循环还按 4 走，高 4 位永不刷新。改成 `{LED_NUM{1'b0}}` 和 `i < LED_NUM`；更好的是用拼接移位，一行替代 for 循环。

**问题③ for 里的 integer 声明**

`for(integer i = 1; ...)` 是 SystemVerilog 语法。Verilog-2001 必须先声明 `integer i;` 再 `for (i = 1; ...)`。Vivado 按后缀解析：`.v` → Verilog-2001 报错，`.sv` → OK。

补充概念：这个 for **不是软件循环**，综合时被完全展开成 4 组并行触发器，没有循环开销。

**问题④ 位宽**

`led <= 4'd0` 靠零扩展恰好正确，但依赖隐式扩展是坏习惯（`4'd5` 会截断）。用 `{LED_NUM{1'b0}}` 或 SV 的 `'0`。

**小建议**

1. `>=` 改 `==`：`>=` 会掩盖计数器溢出 bug
2. 50MHz 写死：`49_999_999` 隐含 50MHz，ZYNQ PL 常见 100MHz/125MHz，提成参数 `CNT_MAX`
3. 加 `` `default_nettype none ``

**修正版**

```verilog
`default_nettype none

module led #(
    parameter LED_NUM = 4,
    parameter CNT_MAX = 32'd49_999_999   // 50MHz→1s；100MHz 改 99_999_999
)(
    input  wire               sys_clk,
    input  wire               rst_n,
    output reg  [LED_NUM-1:0] led
);
    reg [31:0] timer_cnt;

    always @(posedge sys_clk or negedge rst_n) begin
        if (!rst_n) begin
            timer_cnt <= 32'd0;
            led       <= {LED_NUM{1'b0}};
        end
        else if (timer_cnt == CNT_MAX) begin
            timer_cnt <= 32'd0;
            led       <= {led[LED_NUM-2:0], led[LED_NUM-1]};  // 循环左移
        end
        else
            timer_cnt <= timer_cnt + 32'd1;
    end
endmodule

`default_nettype wire
```

**Testbench（把 CNT_MAX 调小快速验证）**

```verilog
`timescale 1ns/1ps
module tb_led;
    reg  clk = 0, rst_n = 0;
    wire [3:0] led;
    led #(.LED_NUM(4), .CNT_MAX(3)) u_led (.sys_clk(clk), .rst_n(rst_n), .led(led));
    always #5 clk = ~clk;
    initial begin #20 rst_n = 1; #200 $finish; end
    initial $monitor("t=%0t  led=%b", $time, led);
endmodule
```

期望：`0000 → 0001 → 0010 → 0100 → 1000 → 0001 …`

**关键教学点**：`<=` 非阻塞赋值，右边统一取"上一拍的值"再统一更新，所以语句顺序不影响结果——for 里写还是拆开写综合结果一致。

---

### Q4. Vivado 综合后 Device 图是什么？为什么我的逻辑全没了？

**图是什么**：Vivado 的 **Device 视图**（Device 标签页），不是综合结果图。显示 `xc7z020clg400-2` 芯片平面图：

- 每个小方块 = 一个 Slice
- 左半边浅色 = PS（ARM Cortex-A9 双核），右半边深色 = PL（可编程逻辑）
- 中间竖向直条 = BRAM（280 块）和 DSP（220 个），位置固定
- 右边缘彩色列 = IOB 引脚
- 细粉水平线 = 设计中当前唯一的逻辑

**发现的问题**：打开 `led.dcp` 只有 `GND` + 4 个 `led_OBUF`，**36 个 FF 和 42 个 LUT 全被优化掉**，OBUF 驱动来自常量 0。

**根因（二分实验定位）**：**复位值全 0 + 循环移位/纯移位** → 常量传播把整个移位链删掉。

| 测试 | 结果 |
|---|---|
| `led <= {led[2:0], led[3]}`（无复位） | 0 FF ❌ |
| `led <= {led[2:0], 1'b1}` 4 位 | 0 FF ❌ |
| 同上，8 位 | 8 FF ✅ |
| `led <= {led[2:0], din}` 输入驱动 | 4 FF ✅ |
| `led <= q + 1` 计数器 | 4 FF ✅ |
| 循环移位 + 复位全 0 | 0 FF ❌ |
| 循环移位 + 复位值 = 1 | 4 FF ✅ |

原理：复位后 led=0000，0000 循环左移仍是 0000，工具推断"永远为 0"直接删除。`{led[2:0],1'b1}` 从 0 移 4 拍后变 1111 并收敛，也被删（8 位未触发面积/时序阈值）。

⚠️ 经典仿真-综合不一致陷阱：仿真正常流转，综合后全丢。

**重要补充：原版 `~led[0]` 不会触发这个 bug**

用户最初的 `led[0] <= ~led[0]` 版综合实测 **6 个 FF 全部保留**（led_reg[0..3] + timer_cnt_reg），因为 0000 → 0001 状态会变，不是常量。是"改用纯循环移位 `{led[2:0], led[3]}`"才引入了恒 0 问题。所以：

- 原版问题 = 图案错（0101↔1010 死循环），但综合正常
- 循环移位版问题 = 图案对，但复位 0 导致被优化删除

两者叠加的坑：修图案时换了写法，反而引入了综合问题。

**"整条链被删"的含义**：一个信号被证明为常量后，所有只为它服务的上游逻辑沿数据流递归消失：

1. `led` 输出恒等于 0 → 删 led_reg[0..3]
2. 没人看 led → 谁控制它？`timer_cnt == CNT_MAX` → 删比较器
3. 比较器唯一消费者是 timer_cnt 使能 → 删 timer_cnt_reg[*]
4. 只剩输出端口接常量 0

实测对比：原版 `~led[0]` 综合出 led_reg[0..3] + timer_cnt_reg + 比较器；循环移位版（复位 0）只剩 GND + 4 个 OBUF。

**修复方案（已验证）**

方案 A（推荐，行为合理）：复位值给非零初值

```verilog
if (!rst_n) begin
    timer_cnt <= 32'd0;
    led       <= {{(LED_NUM-1){1'b0}}, 1'b1};   // 复位值 = 1
end
```

实测综合结果：36 FF + 42 LUT ✅

方案 B：保持复位全 0，加 keep 属性阻止优化

```verilog
(* keep = "true" *) reg [LED_NUM-1:0] led;
```

方案 C：取反绕回 `{led[N-2:0], ~led[N-1]}`，能活但序列变成 0000→0001→0011→0111，不是纯流水灯，不推荐。

**检查清单**

1. 重新综合后看 Device 图，Slice 里出现密集小点说明寄存器活了
2. 综合报告 `Slice Registers` 应为 36 而非 0
3. 加 `` `default_nettype none ``
4. 用 CNT_MAX=3 仿真，期望 0001→0010→0100→1000→0001

---

### Q5. 重新综合后的 Device 图怎么看？我的逻辑在图里哪个位置？

**Device 视图 = 芯片物理平面图，不是电路图**

显示 `xc7z020clg400` 的物理版图，和代码没有直接图形对应。

| 图上的东西 | 实际含义 |
|---|---|
| 左侧大块空白 | PS 部分（ARM Cortex-A9 + 外设），固定硅片 |
| 右侧大片区域 | PL 部分（可编程逻辑），设计只可能落这里 |
| 细竖直彩条（暗红/绿） | BRAM（280块）和 DSP（220个）硬核列，位置固定 |
| 紫/蓝横竖线，X0Y2/X1Y2 等 | 时钟区域（Clock Region）分隔网格 |
| 右侧边缘黄/红列 | IOB 引脚 bank |
| 白色小方块/粉色块 | 选中对象或区域高亮，不是逻辑 |

**为什么看不见自己的逻辑**

重新综合后实测：

```
Slice Registers: 36 / 106400 (0.03%)
Slice LUTs:      42 / 53200  (0.08%)
```

只占芯片 0.03%，全芯片缩放视图里连一个像素都不到。而且工程只跑了 `synth_1`，没跑 `impl_1`：

```
project_vivado_test1.runs/
└── synth_1/     ← 只有这个
```

综合只做逻辑网表，不做布局，Vivado 此时还没决定触发器放哪，Device 图自然画不出。边缘的小块是 XDC 里约束死的引脚 IOB（M14/M15/K16/J16/U18/N15）。

**怎么找到自己的逻辑**

方法1：先跑 implementation（必须）。Flow Navigator → IMPLEMENTATION → Run Implementation，跑完打开 Implemented Design 才会画出摆好的 LUT/FF/布线。

方法2：搜索 + Locate in Device。`Ctrl+F` 输入 `led_reg`，选中后右键 Locate in Device（`Ctrl+F3`），自动缩放高亮。

方法3：Netlist 面板展开 led → 点 `led_reg[0]` → 右键 Locate in Device。

**实际布局位置（用你的源码和 XDC 跑过 synth→opt→place）**

```
led_reg[0..3]     → SLICE_X112Y103
timer_cnt_reg[0]  → SLICE_X112Y96
timer_cnt_reg[31] → SLICE_X111Y103
全部逻辑范围      → SLICE_X109..112, Y96..103
LED 引脚 IOB      → IOB_X1Y101 ~ IOB_X1Y104
时钟 BUFG         → BUFGCTRL_X0Y16
```

即 PL 右侧、靠近 LED 引脚的一小撮 slice（约 4 列 × 8 行），Vivado 总把逻辑摆在要驱动的 IOB 附近。图上看是右侧边缘黄色 IOB 列往左一点点。

**更值得看的图：RTL Schematic**

对新手 Device 图基本没用。Flow Navigator → RTL ANALYSIS → Open Elaborated Design → Schematic，画的是逻辑原理图，能直接看到 32 位计数器、`timer_cnt == CNT_MAX` 比较器、4 位循环移位链及连线。

**该看哪里**

| 想知道 | 看哪里 |
|---|---|
| 电路逻辑结构 | RTL Schematic（Elaborated Design） |
| 用了多少资源 | Report Utilization |
| 电路放到芯片哪里 | 实现后 Device 图 + Locate in Device |
| 功能对不对 | Simulation |

紫色网格线、BRAM 列、PS 块都是芯片固有结构，和代码无关。

---

### Q6. 实现后的 Device 图出现青蓝色点阵是什么？为什么这么大？

**与 Q5 的区别**：这张图已经跑了实现（`impl_1`），并且加入了 ILA 调试核，所以能看到布局后的逻辑。

| | 只综合 | 实现后 |
|---|---|---|
| 逻辑显示 | 无（未布局） | 青蓝点阵 |
| 位置 | — | PL 区 X1Y2/X1Y1，右侧靠 IOB |

**工程里实际有三部分**

```
led.v        流水灯           → 36 FF + 42 LUT（很小）
led_test1.v  testbench        → 仿真用，不参与综合
ila_0        ILA 调试核       → 占绝大部分资源
dbg_hub      调试集线器       → 固定插入
```

实测资源（`led_utilization_placed.rpt`）：

```
Slice LUTs:            1193 (2.24%)
LUT as Shift Register:   97
LUT as Distributed RAM:  24
RAMB36E1:                 1   ← ILA 数据缓存
RAMB18E1:                 1
BSCANE2:                  1   ← JTAG 调试通道
```

真正的流水灯只占 36 FF / 42 LUT，其余 ~95% 是 ILA + dbg_hub。

**图中元素**

| 元素 | 含义 |
|---|---|
| 青蓝色点阵 | 已布局布线的 LUT/FF/BRAM |
| 左上/中间白色粉色块 | 高亮的选中对象 |
| 右侧黄色列 | IOB 引脚 |
| 红色条带 | 已占用 IOB bank |
| 深色竖条 | BRAM/DSP 硬核列（基本空） |

**怎么定位自己的逻辑**

1. `Ctrl+F` 搜索 `led_reg`，自动高亮定位
2. Netlist 面板 → 点 `led_reg[0]` → 右键 Locate in Device
3. 搜索 `dbg_hub` / `ila_0` 看调试核占的大块区域

**关于 ILA**

ILA（集成逻辑分析仪）通过 JTAG 抓芯片内部信号波形，只用于上板调试，不参与功能。占 ~95% 资源。仅验证功能用仿真即可，确认正确后移除 ILA，资源回到 36 FF / 42 LUT。

**结论**：青蓝色 = 设计 + ILA 调试核的物理摆放位置，位于 PL 右侧紧邻 LED 引脚。看电路结构去 RTL Schematic，看资源去 Report Utilization。

---

### Q7. 图中的 X0Y1 等名字代表什么意思？

**是 Clock Region（时钟区域）的名字**，Vivado 把芯片划分成矩形管理单元。

命名规则：

```
X0Y1
│ │
│ └─ Y = 行号（纵坐标，从 0 开始，越大越靠上）
└─── X = 列号（横坐标，从 0 开始，越大越靠右）
```

原点在**左下角**，Y 往上增加（与屏幕坐标相反）。

**xc7z020clg400 的完整划分（实测）**

| 区域 | Slice X 范围 | Slice Y 范围 | slice 数 | 位置 |
|---|---|---|---|---|
| X0Y0 | 0..49 | 0..49 | 2500 | 左下 |
| X0Y1 | 26..49 | 50..99 | 1200 | 左中 |
| X0Y2 | 26..49 | 100..149 | 1200 | 左上 |
| X1Y0 | 50..113 | 0..49 | 3200 | 右下（最大） |
| X1Y1 | 50..113 | 50..99 | 2600 | 右中 |
| X1Y2 | 50..113 | 100..149 | 2600 | 右上 |

X0 列更窄（24 列 vs 64 列），因为左侧被 PS（ARM 硬核）占据，PL 的 slice 从 X=26 才开始。

**时钟区域的作用**

1. 跨区域通信布线长、延迟高；同区域连线短延迟低。Vivado 布局尽量把相关逻辑放同区域。
2. 每个时钟区域有独立的 BUFG 和时钟布线资源。
3. 时序分析会考虑区域边界。

本项目中：led_reg[0..3] 在 SLICE_X112Y103（X1Y2）；timer_cnt[0] 在 SLICE_X112Y96（X1Y1）；timer_cnt[31] 在 SLICE_X111Y103（X1Y2）。逻辑跨越 X1Y1 和 X1Y2 两个区域（在 Y=100 边界附近），因为设计小，被摆在 LED 引脚 IOB_X1Y101..104 附近。

**三层坐标体系（别混）**

| 层级 | 命名例子 | 含义 | 范围 |
|---|---|---|---|
| Clock Region | `X0Y1` | 时钟区域，最大一极 | 6 个 |
| Slice | `SLICE_X112Y103` | 逻辑单元（8 LUT + 16 FF） | X 0~113, Y 0~149 |
| 站点 | `IOB_X1Y104` | IO 引脚缓冲 | — |

从大到小：Clock Region ⊃ 若干 Slice ⊃ 若干 LUT/FF。

紫色网格线就是时钟区域边界，作用是帮助理解逻辑铺开在芯片的物理位置。

---

### Q8. Setup Debug 里 DRIVER Cell 是什么？为什么我是 Multiple 不是 FDRE？

**DRIVER Cell**：Setup Debug 显示每个要抓的 net 由谁驱动，Vivado 需要驱动器类型来正确接 ILA 探针。

| 显示 | 含义 |
|---|---|
| FDRE/FDCE/FDPE | 触发器驱动，最理想 |
| Multiple | 这个 net 有多个驱动源，或驱动信息解析失败 |
| IBUF | 输入引脚驱动 |
| LUT6 | 组合逻辑驱动 |

**与教程的最大差异：总线展开 vs 折叠**

| | 用户图 | 教程图 |
|---|---|---|
| led_OBUF (4) | 展开，逐 bit 显示 | 折叠 |
| timer_cnt (32) | 展开 | 折叠 |
| led_OBUF[0] | 单独一行，Multiple | 隐藏 |
| 主行 Driver | Multiple | FDRE |

**网表实测结果**

```
led_OBUF[0] <- led_reg[0] (FDPE)   ← 复位值 = 1，置位型
led_OBUF[1] <- led_reg[1] (FDCE)   ← 复位值 = 0，清位型
led_OBUF[2] <- led_reg[2] (FDCE)
led_OBUF[3] <- led_reg[3] (FDCE)
每个 net drivers=1 loads=2
timer_cnt[i] <- timer_cnt_reg[i] (FDCE)
```

**Multiple 的原因**：每个 bit 驱动单元确实不一样（FDPE + 3×FDCE）。折叠显示时 Vivado 给一个代表值 FDRE，展开后如实上报每个 bit，主行汇总为 Multiple。timer_cnt 展开后把进位/比较 LUT 也列进候选网络，所以显示 LUT1/LUT5。

**FDPE vs FDCE vs FDRE 的区别**

- FDRE = 同步复位触发器
- FDCE = 异步复位、清位（复位值 0）
- FDPE = 异步复位、置位（复位值 1）

代码 `always @(posedge clk or negedge rst_n)` 是异步复位，应为 FDCE/FDPE。教程显示 FDRE 说明它用了同步复位（`always @(posedge clk)` 内判 rst_n）。用户 led[0] 复位值是 1 所以是 FDPE，这是修 bug 后的正常副作用。

**处理方法**

1. 点 `led_OBUF (4)` 左边箭头折叠总线，就变成教程那样
2. Multiple 只表示 bit 驱动类型不统一，ILA 照样能抓，不影响功能
3. MARK_DEBUG 应标在内部 reg 上，不要标在端口（否则 Setup Debug 会找 OBUF）

**关于是否需要 ILA**：led_test1.v 是 testbench，还没上板，流水灯功能可用仿真验证。ILA 是上板后才用的工具，插 ILA 会让资源从 36 FF 膨胀到 ~2000。

**建议顺序**

```
1. 折叠总线确认显示
2. 跑行为仿真验证 0001→0010→0100→1000
3. 综合 → 实现 → 生成 bitstream
4. 上板 → 用 ILA 抓真实波形
```

---

### Q9. 教程代码 `led <= ~led` 和我的差异？为什么 timer_cnt 我显示 LUT、教程是 FDRE？

**1. 代码本质差异**

```verilog
-- 教程 --
led <= ~led;          // 4 位整体按位取反

-- 用户最初版 --
led[0] <= ~led[0];
for (i=1..3) led[i] <= led[i-1];   // 逐位搬
```

`~led` 实际效果：

| 时刻 | led |
|---|---|
| 复位 | 0000 |
| 1s | 1111 |
| 2s | 0000 |

不是流水灯，是 4 个灯一起闪（全亮↔全灭）。严格说 `~led` 是对向量按位取反，不是移位。真流水灯必须用循环移位 `{led[2:0], led[3]}`。

**2. timer_cnt 显示 LUT 的原因：搜索方式不同**

实测综合教程代码，逐 bit 检查：

```
bit0..bit31 : timer_cnt_reg[i] (FDCE)   ← 每个 bit 真实驱动都是 FDCE
```

教程主行显示的 FDRE 只是折叠状态下的汇总代表值，不是每个 bit 真实类型。

| 搜索方式 | 结果 |
|---|---|
| 搜 `timer_cnt`（精确） | 匹配 timer_cnt[0..31]，驱动 timer_cnt_reg[i]/Q → FDCE |
| 搜 `timer_cnt*`（通配符） | 把 `timer_cnt[31]_i_2_n_0` 等中间 LUT 网络也框进来 → 主行 Multiple，展开显示 LUT5 |

用户 DCP 实测：带 MARK_DEBUG 的 net 是 led_OBUF[0..3] + timer_cnt[0..31]，`timer_cnt[5]` 真实驱动是 FDCE（timer_cnt_reg[5]/Q），不是 LUT5。

**3. FDRE / FDCE / FDPE / FDSE**

| 类型 | 含义 | 出现条件 |
|---|---|---|
| FDRE | 同步复位 | `always @(posedge clk)` 内判 rst_n |
| FDCE | 异步清位，复位值 0 | `always @(posedge clk or negedge rst_n)`，赋 0 |
| FDPE | 异步置位，复位值 1 | 同上，赋 1 |
| FDSE | 同步置位 | 同步复位且赋 1 |

实测验证：

```verilog
always @(posedge sys_clk or negedge rst_n)   // 异步 → FDCE
always @(posedge sys_clk)                    // 同步 → FDRE
```

教程截图显示 FDRE，说明其 RTL 用同步复位写法，截图代码和贴出的代码不是同一份。

**4. `led <= led` 被优化掉**

```verilog
else begin
    led <= led;      // 保持原值，综合器直接删除这条赋值
    timer_cnt <= timer_cnt + 32'd1;
end
```

冗余代码，只用于补全 if-else，不影响功能。真正让 led 保持的是 else 分支不碰 led。

**5. 最终推荐代码**

```verilog
`default_nettype none

module led #(
    parameter LED_NUM = 4,
    parameter CNT_MAX = 32'd49_999_999
)(
    input  wire               sys_clk,
    input  wire               rst_n,
    output reg  [LED_NUM-1:0] led
);
    (* MARK_DEBUG = "true" *) reg [31:0] timer_cnt;

    always @(posedge sys_clk or negedge rst_n) begin
        if (!rst_n) begin
            timer_cnt <= 32'd0;
            led       <= {{(LED_NUM-1){1'b0}}, 1'b1};
        end
        else if (timer_cnt == CNT_MAX) begin
            timer_cnt <= 32'd0;
            led       <= {led[LED_NUM-2:0], led[LED_NUM-1]};
        end
        else
            timer_cnt <= timer_cnt + 32'd1;
    end
endmodule

`default_nettype wire
```

MARK_DEBUG 标内部 reg，不标端口（标端口会让 Setup Debug 找 OBUF，导致 Multiple）。

**6. 想显示 FDRE**

- 方案 A：改同步复位 `always @(posedge sys_clk)` → 得到 FDRE
- 方案 B：接受 FDCE，它是异步复位的标准结果，完全正确

---

### Q10. CMT 的输入 BUFR、IBUFG、BUFG、GT、BUFH 分别是什么意思？

**时钟路径全景**

```
外部晶振引脚 → IBUF/IBUFG → BUFG → 触发器
                    ↓
                  CMT（MMCM+PLL，分频倍频移相）
                    ↓
                 BUFG（全局）/ BUFH（单区域）
                    ↓
                  触发器
```

这些都是"缓冲器"，区别在于服务的时钟网络范围。类比公路：BUFG 是国家级高速，BUFH 是省道。

**逐个解释**

| 名称 | 全称 | 含义 | 范围 | 数量 |
|---|---|---|---|---|
| IBUFG | Input Buffer Global | 时钟引脚专用输入缓冲，只能接 CC 引脚 | 引脚级 | — |
| BUFG | Global Buffer | 推上全局时钟树 | 全芯片 | 32 |
| BUFH | Horizontal Buffer | 单区域横向时钟网络 | 单区域 | 72 |
| BUFR | Regional Buffer | 单区域 + 内置整数分频 | 单区域 | 16 |
| BUFIO | IO Buffer | 只驱动 IO 逻辑（ISERDES/ODDR） | IO 组 | 16 |
| BUFMRCE | Multi-Region Buffer | 跨多个区域 | 多区域 | 8 |
| GT | Gigabit Transceiver | 高速串行收发器（GTP/GTX/GTH），不是缓冲器 | — | — |

IBUF vs IBUFG：IBUF 接任意 IO，IBUFG 只能接 CC（clock-capable）引脚，有专用低抖动路径。差分时钟用 IBUFGDS。

BUFR 示例（4 分频）：

```verilog
BUFR #(.BUFR_DIVIDE("4")) bufr_inst (
    .I(clk_in), .O(clk_div4), .CE(1'b1), .CLR(1'b0)
);
```

GT 出现在 CMT 输入列表：高速串行通信时从数据中恢复时钟（CDR），RXOUTCLK 经 GT → MMCM → BUFG 进入逻辑。

**引用那句话的含义**

CMT（Clock Management Tile）= MMCM + PLL，负责分频/倍频/移相。输入必须是已有钟质量的信号：

| 输入源 | 场景 |
|---|---|
| IBUFG | 外部晶振直入 MMCM（最常见、最理想） |
| BUFG | 全局时钟二次处理 |
| BUFR | 区域时钟 |
| BUFH | 水平时钟 |
| GT | 串行恢复时钟 |
| 本地布线 | LUT 输出当时钟，抖动大，不推荐 |

"输出需要接到 BUFG 或 BUFH 后再使用"：MMCM 输出引脚驱动能力弱，只能短距离连时钟缓冲器，必须先经 BUFG（全局）或 BUFH（区域）放大才能驱动大量触发器。

**本项目实际使用（xc7z020 综合报告）**

| 资源 | 已用 | 可用 |
|---|---|---|
| BUFGCTRL | 1 | 32 |
| BUFHCE | 0 | 72 |
| BUFR | 0 | 16 |
| BUFIO | 0 | 16 |
| MMCME2_ADV | 0 | 4 |
| PLLE2_ADV | 0 | 4 |

时钟路径：U18 引脚 → IBUF → BUFG(BUFGCTRL_X0Y16) → 所有触发器。50MHz 直接使用，无需分频倍频，4 个 CMT 全部空着。

**实用决策表**

| 需求 | 用什么 |
|---|---|
| 普通系统时钟全芯片用 | IBUFG → BUFG |
| 倍频/分频/移相 | IBUFG → MMCM → BUFG |
| 时钟只在单区域用（省功耗） | MMCM → BUFH |
| IO 高速接口 | MMCM → BUFIO / BUFR |
| 高速串行通信 | GT → MMCM → BUFG |

Vivado 通常自动推断这些缓冲器，一般不需要手写。

**命名对照**

```
IBUFG = In 缓冲 + Global      → 时钟输入
BUFG  = 缓冲 + Global          → 全芯片
BUFH  = 缓冲 + Horizontal      → 单区域（横向）
BUFR  = 缓冲 + Regional        → 单区域 + 分频
BUFIO = 缓冲 + IO              → 只给 IO 逻辑
BUFMR = 缓冲 + Multi-Region    → 跨多个区域
GT    = 高速串行收发器
CMT   = MMCM + PLL
```

---

### Q11. FPGA 内部集成的 PLL 是硬核还是逻辑实现？调用 PLL IP 是配置硬核吗？

**结论**

| 问题 | 答案 |
|---|---|
| 内部 PLL 是本来就有的吗 | 是硬核，芯片出厂固定硅片电路 |
| 调用 PLL IP 是用逻辑门实现 PLL 吗 | 不是，IP 只是配置参数 + 包装，底层用已有硬核 |

**实验证据（实际综合）**

实验 A：例化 MMCM 原语

```verilog
MMCME2_BASE #(...) mmcm_i (...);
```

结果：LUT=1，FF=16，MMCM=1，BUFG=1

实验 B：纯逻辑二分频

```verilog
always @(posedge clk_in) clk_div2 <= ~clk_div2;
```

结果：LUT=2，FF=17，MMCM=0，BUFG=1

用 MMCM 时 LUT 只有 1 个，MMCM 硬核 1 个。若 PLL 是逻辑门搭的，需要几百个 LUT，而实际只用了 1 个 LUT。

**为什么逻辑门搭不出 PLL**

PLL 结构：鉴相器 PD → 环路滤波器 → 压控振荡器 VCO，VCO 输出经分频器反馈回 PD。

| 部件 | 性质 | LUT 能实现吗 |
|---|---|---|
| 鉴相器 PD | 数字 | 可以 |
| 分频器 | 数字 | 可以 |
| 环路滤波器 | 模拟（RC 低通） | 不能 |
| 压控振荡器 VCO | 模拟（电压控频率） | 不能 |

PLL 需要"用电压控制振荡频率"，这是模拟电路。LUT 只能做布尔逻辑，无法产生连续可调的模拟电压。MMCM 比 PLL 多小数分频和动态移相，同样依赖模拟 VCO。

**FPGA 里的三类东西**

| 类型 | 例子 | 能否改动 | 占资源 |
|---|---|---|---|
| 硬核 Hard IP | MMCM/PLL、DSP48、BRAM、GTX、ARM 核 | 固定硅片 | 独立计数 |
| 软核 Soft IP | MicroBlaze、LUT 实现的 FIFO | 可裁可改 | 占 LUT/FF |
| 可编程逻辑 | LUT、FF、CARRY | 任意连接 | 本身 |

Zynq-7020 有 4 个 CMT，每个含 1 个 MMCM + 1 个 PLL，固定区域只能使用不能改造。

**IP Core 做了什么**

```
填参数（50MHz→100MHz）
  ↓ 生成 .xci 配置 + Verilog 包装模块
  ↓ 包装模块内部例化 MMCME2_ADV 原语并写属性
  ↓ 综合时把参数映射到硬核配置寄存器
  ↓ 上电后硬件按配置工作
```

类比：PLL 硬核是焊在板上的可调电源，IP Core 是拧旋钮的说明书。

**什么才是纯逻辑的时钟**

数字分频器（纯 LUT+FF）：

```verilog
reg [24:0] cnt;
always @(posedge clk_in)
    if (cnt == 24_999_999) begin cnt <= 0; clk_slow <= ~clk_slow; end
    else cnt <= cnt + 1;
```

数字分频 vs PLL：

| | 数字分频 | PLL/MMCM |
|---|---|---|
| 输出频率 | 只能比输入慢 | 可以更快（倍频） |
| 相位关系 | 固定 | 可调（精确移相） |
| 抖动 | 差 | 好 |
| 实现 | LUT+FF | 硬核 |
| 资源 | 几个 LUT | 1 个 MMCM |

50MHz 变 100MHz 必须用 PLL，因为分频只能降频，倍频需要比 50MHz 更快的振荡源，只能靠 VCO。

**结论表**

| 说法 | 对错 |
|---|---|
| FPGA 内部集成 PLL | 对，出厂硬核 |
| 可用可编程逻辑实现 PLL | 错，VCO 和滤波器是模拟电路 |
| 调用 PLL IP = 用逻辑实现 PLL | 错，IP 只是配置硬核 |
| 可用逻辑实现分频器 | 对，但只能降频 |
| 100MHz 可用逻辑分频得到 | 错，必须用 PLL/MMCM 倍频 |

---

### Q12. IP 是什么？IP 和硬核、软核的关系？

**IP = Intellectual Property（知识产权核）**，FPGA 语境下指预先设计好、可直接复用的功能模块。

类比软件：调用 printf() ↔ 例化 UART IP；import numpy ↔ 引入 PLL IP；npm 装包 ↔ IP Catalog 添加核。

**工程里的实例：ila_0**

```
.srcs/sources_1/ip/ila_0/ila_0.xci          配置单
.gen/sources_1/ip/ila_0/
  ├─ ila_0_stub.v      对外接口外壳（black box）
  ├─ ila_0.veo         例化模板
  ├─ ila_0_ooc.xdc     时序约束
  ├─ ila_0.dcp         综合网表
  └─ hdl/              真正实现
      ├─ ila_v6_2_syn_rfs.v
      ├─ blk_mem_gen_v8_4_vhsyn_rfs.vhd
      └─ fifo_generator_v13_1_vhsyn_rfs.vhd
```

xci 内容（实测读出）：

```
IP 名称:        ila_0
组件名:         xilinx.com:ip:ila:6.2     ← 厂商:类别:名称:版本
C_NUM_OF_PROBES = 2
C_DATA_DEPTH    = 1024
C_PROBE0_WIDTH  = 32
C_PROBE1_WIDTH  = 4
```

stub 文件只有端口没有实现，注释标 `syn_black_box`。hdl 目录里还嵌套引用了 BRAM、FIFO 两个更底层的 IP（IP 可嵌套）。

**IP 的三种实现方式（IP 不等于硬核）**

| 实现类型 | 例子 | 占用资源 |
|---|---|---|
| 纯硬核 | MMCM/PLL、DSP48、BRAM、GTX | 独立硬核 |
| 纯软核 | 多数 AXI 协议模块 | LUT + FF |
| 混合 | ILA（BRAM 存储 + LUT 逻辑） | BRAM + LUT + FF |

ILA 实测：RAMB36E1 ×1、RAMB18E1 ×1（硬核 BRAM）、1193 LUT + 1716 FDRE（软逻辑）、BSCANE2 ×1（硬核 JTAG）。

**常见 IP 分类**

| 类别 | 典型 IP |
|---|---|
| 时钟 | Clocking Wizard（MMCM/PLL） |
| 存储 | FIFO Generator、Block Memory Generator |
| 通信 | AXI UART、AXI GPIO、AXI Ethernet |
| 数学 | Multiplier、CORDIC、DDS Compiler |
| 视频 | Video Timing Controller、AXI VDMA |
| 调试 | ILA、VIO、System ILA |
| 处理器 | MicroBlaze、Processing System 7 |

**使用流程**

```
IP Catalog 选核 → 填参数生成 .xci → 自动生成 stub+hdl → 例化 → 综合展开 → 实现
```

例化示例：

```verilog
clk_wiz_0 u_pll (
    .clk_in1  (sys_clk),
    .clk_out1 (clk_100m),
    .reset    (~rst_n),
    .locked   (pll_locked)
);
```

**优缺点**

优点：省时间、经过验证、性能优化、参数化
缺点：黑盒不可改、占资源、参数学习曲线、跨平台不通用

**概念区分**

| 术语 | 含义 |
|---|---|
| IP Core | 功能模块（广义商业/工程概念） |
| 硬核 Hard IP | 芯片固化电路（PLL、DSP、BRAM） |
| 软核 Soft IP | LUT 实现的逻辑（MicroBlaze） |

IP 是大概念，硬核/软核是它的实现方式。

**已接触的 IP**

| IP | 类型 | 用途 |
|---|---|---|
| ila_0 | 混合 | 调试抓波形 |
| Clocking Wizard | 硬核 MMCM | 生成 100MHz |
| AXI GPIO | 软核 | PS 控制 PL 引脚 |
| Processing System 7 | 硬核 ARM | ZYNQ PS |

ZYNQ 核心优势：ARM 硬核（PS）经 AXI 总线连到 PL，PL 可塞各种 IP 做软硬件协同。

---

### Q13. 生成 PLL IP 后弹窗 "output products previously generated and up-to-date" 是什么意思？

**弹窗内容**

```
Generate of output products did not run again as all output products
were previously generated and up-to-date.
```

**是正常信息提示，不是错误。** 蓝色 i 图标 = Information。含义：输出文件之前已生成且是最新的，Vivado 跳过重复生成。

**触发原因**：不是第一次点 Generate。Vivado 对比 .xci 时间戳和 gen/ 目录已生成文件：

```
.xci 未变 + 生成文件最新  → 跳过，弹提示
.xci 变了 + 生成文件过期  → 重新生成，无提示
```

**用户的 PLL 配置（/home/lixiang/ZYNQ/workspace/pll_test/）**

| 参数 | 值 |
|---|---|
| IP 类型 | xilinx.com:ip:clk_wiz:6.0 |
| 实现原语 | MMCM |
| 输入频率 | 50.000 MHz |
| 输出1 | 200.000 MHz |
| 输出2 | 100.000 MHz |
| CLKFBOUT_MULT_F | 20.0 |
| DIVCLK_DIVIDE | 1 |
| CLKOUT0_DIVIDE_F | 5.0 |
| CLKOUT1_DIVIDE | 10 |
| USE_LOCKED | 1 |
| USE_RESET | 1 |

验算（VCO 频率法）：

```
VCO   = 50 × 20 ÷ 1 = 1000 MHz
输出1 = 1000 ÷ 5  = 200 MHz  ✓
输出2 = 1000 ÷ 10 = 100 MHz  ✓
```

VCO 1000MHz 在 Zynq-7020 (-2) 合法范围 600~1200MHz 内。

**确认已生成**：`pll_test.gen/sources_1/ip/clk_wiz_0/` 下有 stub.v、.veo、.dcp、ooc.xdc、hdl/；`pll_test.runs/clk_wiz_0_synth_1/` 存在说明 IP 独立综合已完成。

**IP 右键菜单选项区别**

| 选项 | 作用 |
|---|---|
| Generate Output Products | 生成仿真/综合/约束等下游文件 |
| Synthesize IP | 立即对 IP 做 OOC 独立综合 |
| Reset Output Products | 删掉已生成文件 |
| Upgrade IP | 升级到新版 IP |

**Generate 之后必须例化**

例化模板（clk_wiz_0.veo）：

```verilog
clk_wiz_0 your_instance_name (
    .clk_out1(clk_out1),   // 200MHz
    .clk_out2(clk_out2),   // 100MHz
    .reset(reset),         // 高有效复位
    .locked(locked),       // 1=锁定
    .clk_in1(clk_in1)      // 50MHz
);
```

**两个必须注意的坑**

坑1：locked 必须接复位。MMCM 上电需几百个周期稳定，期间输出时钟不可靠：

```verilog
always @(posedge clk_100m or negedge locked)
    if (!locked) ...
```

坑2：USE_RESET=1 时 reset 高有效，`rst_n` 低有效需取反：

```verilog
.reset (~rst_n)   // 正确
.reset (rst_n)    // 错误
```

**配置提醒**：NUM_OUT_CLKS=4 但只配置了输出 1、2 的频率。检查 Tab 中输出 3、4 是否启用；未启用建议改成 2，否则浪费资源。

---

### Q14. Timing Constraints Wizard 里 Primary Clocks 为什么没有 sys_clk？

**诊断结果**：打开综合后的 DCP 检查

```
CLOCK_COUNT: 0
```

设计里一个时钟都没有定义。

**根因**：`pll_test.xdc` 里只有引脚约束，没有 `create_clock`：

```tcl
set_property PACKAGE_PIN F17 [get_ports clk_out]
set_property PACKAGE_PIN N15 [get_ports rst_n]
set_property PACKAGE_PIN U18 [get_ports sys_clk]
set_property IOSTANDARD LVCMOS33 [get_ports sys_clk]
set_property IOSTANDARD LVCMOS33 [get_ports rst_n]
set_property IOSTANDARD LVCMOS33 [get_ports clk_out]
```

引脚约束只告诉 Vivado 信号从哪个引脚进出，不知道它是时钟、也不知道频率。Vivado 不会自动推断。

**Wizard 逻辑**：扫描设计找已定义的时钟 → 一个都没有 → Primary Clocks 空白。不是坏了，是没给时钟信息。

**解决方法：加 create_clock**

```tcl
create_clock -period 20.000 -name sys_clk -waveform {0.000 10.000} [get_ports sys_clk]
```

| 参数 | 含义 |
|---|---|
| -period 20.000 | 周期 20ns = 50MHz |
| -name sys_clk | 时钟名 |
| -waveform {0.000 10.000} | 上升沿 0ns，下降沿 10ns，50% 占空比 |
| [get_ports sys_clk] | 约束到端口 |

周期与频率换算：

```
周期(ns) = 1000 ÷ 频率(MHz)
50MHz  → 20 ns
100MHz → 10 ns
200MHz → 5  ns
```

**时钟自动传播**：约束 sys_clk 后，Vivado 沿时钟树传播，读 MMCM 配置，自动推导出 clk_out1=200MHz、clk_out2=100MHz 等派生时钟。MMCM 输出通常不需要手写约束。

**可选补充**：

```tcl
set_false_path -from [get_ports rst_n]
```

**方法 B：在 Wizard 里手动添加**

空白区点 `+`，填 Object=sys_clk、Name=sys_clk、Frequency=50MHz、Period=20ns、Rise/Fall=0/10，Wizard 自动把 Tcl 写进 XDC。

**发现的另一个问题**

顶层 `.clk_out4(clk_out)` 接的是第 4 路输出，但 IP 只配了 CLKOUT1=200MHz、CLKOUT2=100MHz。建议打开 IP 设置检查 clk_out3/4 频率，或改用 `.clk_out2()`。clk_out1~3 全悬空却例化了 4 路输出，浪费布线资源；只用一路时应把 NUM_OUT_CLKS 改成 1 或 2。

**完整 XDC**

```tcl
# 引脚约束
set_property PACKAGE_PIN U18 [get_ports sys_clk]
set_property PACKAGE_PIN N15 [get_ports rst_n]
set_property PACKAGE_PIN F17 [get_ports clk_out]
set_property IOSTANDARD LVCMOS33 [get_ports sys_clk]
set_property IOSTANDARD LVCMOS33 [get_ports rst_n]
set_property IOSTANDARD LVCMOS33 [get_ports clk_out]

# 时钟约束（必须）
create_clock -period 20.000 -name sys_clk -waveform {0.000 10.000} [get_ports sys_clk]
```

---

### Q15. 用 Wizard 也没扫出 sys_clk，教程却能扫出来，为什么？

**诊断结果**（检查 pll_test 综合后 DCP）

```
FF_COUNT:     0       设计里一个触发器都没有
LUT_COUNT:    1
TOTAL_CELLS:  4
  clk_wiz_0_inst      clk_wiz_0
  clk_wiz_0_inst_i_1  LUT1（reset 取反）
  rst_n_IBUF_inst     IBUF
  clk_out_OBUF_inst   OBUF
```

sys_clk 的 IBUF 根本没被综合出来（日志里只有 1 个 IBUF，是 rst_n 的）。

**根因**：顶层逻辑是

```verilog
clk_wiz_0 u_pll (
    .clk_in1  (sys_clk),
    .clk_out4 (clk_out)
);
```

clk_out4 除了引到引脚没有任何负载，整条链是 sys_clk 引脚 → MMCM → 直接出引脚。Vivado 认为这个时钟没有任何"要同步的东西"，于是不生成 clock network，create_clock 找不到目标路径，Wizard 扫描结果为空。

关键理解：时钟存在，但时钟网络不存在——因为没有触发器在消费它。

**教程为什么能扫出来**：教程顶层一定有真正使用时钟的逻辑，例如

```verilog
reg [23:0] cnt;
always @(posedge clk_100m)   // 有触发器消费时钟
    cnt <= cnt + 1;
```

有触发器挂在时钟上 → Vivado 推断出时钟网络 → Wizard 能扫到 sys_clk。

**两个原因叠加**

| 原因 | 证据 |
|---|---|
| 没有触发器消费时钟 | FF_COUNT: 0 |
| 没有 create_clock | XDC 只有引脚约束 |

第一个是为什么时钟网络没生成，第二个是为什么工具不知道频率。

**验证方法：加一个计数器**

```verilog
wire clk_out4_w, locked;
reg  [23:0] cnt;
clk_wiz_0 clk_wiz_0_inst (
    .clk_in1 (sys_clk), .clk_out1(), .clk_out2(), .clk_out3(),
    .clk_out4(clk_out4_w), .reset(~rst_n), .locked(locked)
);
always @(posedge clk_out4_w or negedge locked)
    if (!locked) cnt <= 24'd0;
    else         cnt <= cnt + 1'b1;
assign clk_out = clk_out4_w;
```

重新综合后 sys_clk 会出现在 Wizard 里。

**但更推荐直接写 XDC**：Wizard 只是生成 Tcl 的图形界面，手写一行更快：

```tcl
create_clock -period 20.000 -name sys_clk -waveform {0.000 10.000} [get_ports sys_clk]
```

**clk_out4 的危险性**：IP 只配了 CLKOUT1=200MHz、CLKOUT2=100MHz，clk_out3/4 频率未配置，却偏偏接了 clk_out4。应打开 IP 设置 → Output Clocks 确认 3/4 是否启用及频率。

**最小可行实验**

1. IP 设置：只启用 clk_out1=100MHz，NUM_OUT_CLKS=1
2. 顶层：用 100MHz 驱动计数器，高位接 LED
3. XDC：引脚约束 + create_clock

这样有触发器消费时钟（Wizard 能扫到）、有时钟约束（可做时序分析）、LED 闪烁可肉眼验证。

---

### Q16. 写一个 PLL testbench 并验证 clk_out4 频率

**PLL IP 实际配置（clk_wiz_0，MMCM）**

```
VCO = 50MHz x 20 / 1 = 1000 MHz
clk_out1 = 1000 / 5  = 200 MHz
clk_out2 = 1000 / 10 = 100 MHz
clk_out3 = 1000 / 20 =  50 MHz
clk_out4 = 1000 / 40 =  25 MHz   ← 顶层接的是这个
```

**testbench 文件**：`pll_test.srcs/sim_1/new/tb_pll_test.v`

关键三段：

```verilog
// 1. 时钟生成：半周期 10ns -> 周期 20ns -> 50MHz
initial sys_clk = 1'b0;
always #10 sys_clk = ~sys_clk;

// 2. 复位时序：必须等 MMCM 锁定
rst_n = 1'b0;
#100;              // 按住复位
rst_n = 1'b1;      // 释放
#20000;            // 等 20us 让 MMCM 锁定

// 3. 周期自动测量（不靠肉眼数格子）
@(posedge clk_out);
t_rise_prev = $realtime;
repeat (5) begin
    @(posedge clk_out);
    period_meas = $realtime - t_rise_prev;
    t_rise_prev = $realtime;
    $display("period = %0.2f ns (=> %0.2f MHz)", period_meas, 1000.0/period_meas);
end
```

**仿真实测结果（已跑通）**

```
[100000]  rst_n released (high)
[810000]  measured period = 800.00 ns  (=> 1.25 MHz)   ← 锁定前过渡
[850000]  measured period = 40.00 ns   (=> 25.00 MHz)  ← 锁定完成
[890000]  measured period = 40.00 ns   (=> 25.00 MHz)
[930000]  measured period = 40.00 ns   (=> 25.00 MHz)
[970000]  measured period = 40.00 ns   (=> 25.00 MHz)

Average clk_out period = 40.00 ns
Average clk_out frequency = 25.00 MHz
```

实测 25.00 MHz，与理论值完全吻合。

**仿真环境注意**

命令行仿真需要 unisims_ver 库和 glbl 模块：

```bash
xvlog -L unisims_ver -sv glbl.v clk_wiz_0_clk_wiz.v clk_wiz_0.v pll_test.v tb_pll_test.v
xelab -L unisims_ver tb_pll_test glbl -s tb_sim -debug typical
xsim tb_sim -runall
```

Vivado 项目模式（Run Behavioral Simulation）通常自动处理。

**关键教学点：800ns 过渡值证明 locked 必须用**

PLL 锁定前输出频率乱跳，下游逻辑直接用会行为不可预测。正确做法：

```verilog
always @(posedge clk_out or negedge locked)
    if (!locked) ...   // 保持复位
    else         ...   // 正常工作
```

**仿真能看到但综合上板看不到**

当前顶层 clk_out 只输出到引脚，无触发器消费，综合会优化掉时钟网络（FF_COUNT=0）。要上板必须加计数器消费时钟：

```verilog
reg [23:0] cnt;
always @(posedge clk_25m or negedge locked)
    if (!locked) cnt <= 24'd0;
    else         cnt <= cnt + 1'b1;
assign led = cnt[23:20];
```

---

### Q17. module、例化是什么意思？分析 ram_test 代码

**三个概念**

| 问题 | 答案 |
|---|---|
| module 是什么 | 用 Verilog 描述一个硬件模块的设计蓝图：名字、端口、内部信号和逻辑。类比 class 定义 / 函数 |
| 为什么 module 里能实例化 | 硬件分层拼装，大模块可以由小模块或 IP 拼成 |
| 实例化是什么 | 按 module 蓝图在电路里放一个实际副本并接好线，每次例化产生一份独立硬件 |

语法：

```verilog
<模块名> <实例名> (
    .端口名(外部信号),
    ...
);
```

同一 module 可例化多次，各实例互相独立。

**层次化示例**

```
tb（仿真）          → 例化 pll_test
  └─ pll_test       → 顶层设计，例化 clk_wiz_0
       └─ clk_wiz_0 → IP，内部是 MMCM 原语 + BUFG

ram_test（顶层）    → 例化 ram_ip 和 ila_0
  ├─ ram_ip         → Block Memory Generator IP（BRAM 硬核）
  └─ ila_0          → ILA IP（BRAM + LUT + BSCAN）
```

**ram_test 功能**：上电写 RAM 512 个字（地址 0..511，数据 1..512），写完后停写保持；读口循环读 0..511；ILA 抓 r_data、r_addr 波形。

**逐段分析**

1. 端口与信号
```verilog
input clk, rst_n;
reg  [8:0]  w_addr;   // 写地址 0~511
reg  [15:0] w_data;   // 写数据
reg         wea;      // 写使能
reg  [8:0]  r_addr;   // 读地址
wire [15:0] r_data;   // RAM 输出驱动 → 必须 wire
```

2. 读地址产生
```verilog
always @(posedge clk or negedge rst_n)
    if (!rst_n)       r_addr <= 9'd0;
    else if (|w_addr) r_addr <= r_addr + 1'b1;  // 写开始后开始读
    else              r_addr <= 9'd0;
```
`|w_addr` 是按位或归约（非 0 为 1）。9 位加法溢出自然回绕 511+1→0，实现循环读。

3. 写使能
```verilog
if (!rst_n)       wea <= 1'b0;
else if (&w_addr) wea <= 1'b0;   // 全 1（511）停写
else              wea <= 1'b1;
```
`&w_addr` 按位与归约：9 位全 1 才为真。

4. 写地址与写数据
```verilog
if (wea) begin
    if (&w_addr) begin w_addr <= w_addr; w_data <= w_data; end
    else begin w_addr <= w_addr + 1'b1; w_data <= w_data + 1'b1; end
end
```
时序：复位释放后 T1 wea 块算出 wea<=1；T2 起开始写 addr0=1；到 w_addr=511 写 addr511=512 同拍 wea 变 0；共写 512 个。wea 比 w_addr 慢一拍，但 w_addr 只在 wea=1 时递增，自洽。`w_addr <= w_addr` 等自赋值多余（不赋值 reg 天然保持）。

5. RAM IP 例化（Simple Dual Port RAM，A 口只写 B 口只读）
```verilog
ram_ip ram_ip_inst (
    .clka(clk), .wea(wea), .addra(w_addr), .dina(w_data),
    .clkb(clk), .addrb(r_addr), .doutb(r_data)
);
```

6. ILA IP 例化（原文括号有粘贴错误，正确如下）
```verilog
ila_0 ila_0_inst (
    .clk(clk), .probe0(r_data), .probe1(r_addr)
);
```
手动例化 ILA 与 Setup Debug 自动插入是两条路。

**注意点**

- `&w_addr` 全 1、`|w_addr` 任意 1：归约运算符
- 9 位加法回绕实现循环
- 同地址同拍读写时 BRAM 读出可能旧值/不确定，此处写完再读问题不大
- r_data 无复位，未写前仿真为 X，正常
- 被例化模块输出驱动必须 wire，自己 always 赋值用 reg

---

### Q18. 例化之前的控制代码是怎么设计出来的？思路是什么？

**四步法**

```
需求 → 需要哪些信号 → 每个信号每一拍该是什么值（画时序表） → 翻译成 always
```

**第1步：明确需求**

写 RAM 512 个数（地址 0~511，数据 1~512），写完停；另一边循环读地址 0~511 给 ILA 看。

| 子需求 | 信号 |
|---|---|
| 写 512 个数 | w_addr(9位)、w_data(16位)、wea |
| 写完停手 | 判断"写完"条件 |
| 循环读 | r_addr(9位) |

**第2步：画时序表（核心）**

| 周期 | w_addr | w_data | wea | r_addr | 动作 |
|---|---|---|---|---|---|
| T0 复位后 | 0 | 1 | 0 | 0 | 初始 |
| T1 | 0 | 1 | 1 | 0 | 使能拉高 |
| T2 | 0 | 1 | 1 | 0 | 写 addr0=1 |
| T3 | 1 | 2 | 1 | 0 | 写 addr1=2 |
| … | | | | | |
| T513 | 511 | 512 | 1 | 509 | 写 addr511=512 |
| T514 | 511 | 512 | 0 | 510 | 停写 |
| T515 | 511 | 512 | 0 | 511 | 只读 |
| T516 | 511 | 512 | 0 | 0 回绕 | 循环读 |

**第3步：逐个信号翻译**

w_data：复位 1，每写一次 +1

```verilog
if (!rst_n) w_data <= 16'd1;
else if (wea && !&w_addr) w_data <= w_data + 1'b1;
```

w_addr：复位 0，每写一次 +1；用 `&w_addr` 判断写完（511 = 9 位全 1，2^9 的巧思）

```verilog
if (!rst_n) w_addr <= 9'd0;
else if (wea && !&w_addr) w_addr <= w_addr + 1'b1;
```

wea：复位 0，没满为 1，全 1 为 0

```verilog
if (!rst_n) wea <= 1'b0;
else if (&w_addr) wea <= 1'b0;
else wea <= 1'b1;
```

wea 比 w_addr 慢一拍（T1 才拉高），但 w_addr 只在 wea=1 时递增，两边自洽，不是错误。选寄存器版本是"全寄存器化"教学风格；也可写组合 `assign wea = ~(&w_addr);`。

r_addr：w_addr 非 0 后每拍 +1；9 位加法回绕自动循环 0~511

```verilog
if (!rst_n) r_addr <= 9'd0;
else if (|w_addr) r_addr <= r_addr + 1'b1;
else r_addr <= 9'd0;
```

**第4步：每个 always 只做一件事**

**通用思路模板**

```
1. 我要什么行为？        一句话说清
2. 需要哪些信号？        位宽、方向
3. 每个信号每一拍是什么？ 画时序表（最重要）
4. 翻译成 always         复位值 + 正常规则 + 结束条件
5. 检查边界              位宽、溢出
6. 检查延迟              跨 always 旧值/新值是否自洽
```

**新手误区**

| 误区 | 正确思维 |
|---|---|
| 代码从上到下执行 | 所有 always 并行，每个 clock 同时算下一拍 |
| 用 C 顺序逻辑写 | 每个信号一个状态机 |
| 先写代码再想功能 | 先画时序表，代码只是抄表 |
| 担心 wea 慢一拍 | 画时序表验证自洽 |

**简化写法**

```verilog
wire write_done = &w_addr;
assign wea = !write_done;
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin w_addr <= 0; w_data <= 1; end
    else if (wea) begin w_addr <= w_addr + 1; w_data <= w_data + 1; end
end
```

**学习建议**：练"看代码 → 逆推时序表"，再和 ILA 波形对比。

---

### Q19. 用了 IP 之后怎么知道怎么例化？端口从哪看？

**最直接：看 `.veo` 例化模板**

生成 IP 后，Vivado 会在 gen 目录生成 `.veo` 文件：

```
RAM_test.gen/sources_1/ip/ram_ip/ram_ip.veo
```

内容（可直接复制）：

```verilog
ram_ip your_instance_name (
  .clka(clka),    // input wire clka
  .wea(wea),      // input wire [0 : 0] wea
  .addra(addra),  // input wire [8 : 0] addra
  .dina(dina),    // input wire [15 : 0] dina
  .clkb(clkb),    // input wire clkb
  .addrb(addrb),  // input wire [8 : 0] addrb
  .doutb(doutb)   // output wire [15 : 0] doutb
);
```

注释里有方向 + 位宽，这就是需要的全部信息。

**其他方法**

| 方法 | 位置 |
|---|---|
| `_stub.v`（权威端口声明） | `gen/sources_1/ip/<ip>/<ip>_stub.v`，module 头 + input/output 声明 |
| GUI Sources 面板 | 双击 IP 看 module 头部 |
| IP 配置窗口 | Summary / Ports 标签 |
| Open IP Example Design | 右键 IP 生成带例化的示例工程 |

**端口由 IP 配置决定**

RAM IP 配置：Simple Dual Port、Write Width 16、Depth 512、Enable A/B = 否

| 配置项 | 对应端口 |
|---|---|
| Simple Dual Port | A 口写 clka/wea/addra/dina + B 口读 clkb/addrb/doutb |
| Width 16 | dina[15:0] |
| Depth 512 (2^9) | addra[8:0], addrb[8:0] |
| Enable = 0 | 没有 ena/enb |

改配置端口会变：

| 改动 | 端口变化 |
|---|---|
| Enable Port Type = Use ENA Pin | 多 ena、enb |
| True Dual Port | 两套读写 wea/dina/douta + web/dinb/doutb |
| 输出寄存器 | regcea/rsta 等 |
| 改 ROM | 无 wea/dina |
| Byte Write Enable | wea[1:0] |

**陷阱**：`.veo` 里 `.clka(clka)` 第一个是端口名，括号里是示例信号名，必须换成自己模块里的信号，否则报未声明。

**完整例化示例**

```verilog
ram_ip ram_ip_inst (
  .clka  (clk),
  .wea   (wea),
  .addra (w_addr),
  .dina  (w_data),
  .clkb  (clk),
  .addrb (r_addr),
  .doutb (r_data)
);
```

---

---

### Q20. RAM_test 的 testbench 怎么写？仿真能看到哪些信号？

**核心概念**

- 仿真必须写 testbench：testbench 提供 clk/rst_n 激励，否则 DUT 端口悬空都是 X，什么都动不起来。
- ILA 是上板后的调试工具（嵌在芯片里，JTAG 抓内部信号），仿真阶段用不上；仿真器自动记录所有信号，比 ILA 更强大。
- 仿真时能看到 DUT 内部所有信号（不只是输入输出），无需提前挑 probe。

**testbench 文件位置**：`RAM_test.srcs/sim_1/new/ram_test.v`（模块名 tb_ram_test）

核心写法：

```verilog
`timescale 1ns/1ps
module tb_ram_test;
    reg clk, rst_n;
    ram_test u_dut (.clk(clk), .rst_n(rst_n));

    initial clk = 0;
    always #10 clk = ~clk;           // 50MHz

    initial begin
        rst_n = 0; #100; rst_n = 1;
        #20000 $finish;
    end

    // 层级引用访问 DUT 内部信号
    initial $display("w_addr=%0d", u_dut.w_addr);
endmodule
```

**仿真实测输出（写满 512 个数据）**

```
[100000]    rst_n released
cyc=510   w_addr=503 w_data=504 wea=1 r_addr=502 r_data=502
cyc=518   w_addr=511 w_data=512 wea=1 r_addr=510 r_data=510
cyc=519   w_addr=511 w_data=512 wea=0 r_addr=511 r_data=511  ← 写满停
cyc=520   w_addr=511 w_data=512 wea=0 r_addr=0   r_data=512  ← r_addr 回绕
Final: w_addr=511 w_data=512 wea=0
```

验证结果：写满 511 后 wea 变 0、w_addr 停住不回绕（说明 `wea && !(&w_addr)` 修复生效）；r_addr 循环 0~511。

> 仿真中一条 `Memory Collision Error at 130ns` 警告：读写同一地址同时发生，BRAM 仿真模型提示，不影响功能，上板 ILA 不会报。

**在 Vivado 里跑**：Flow Navigator → SIMULATION → Run Behavioral Simulation；波形窗口左侧 Scope 展开 `tb_ram_test → u_dut` 可拖出所有内部信号。

---

### Q21. testbench 的语法有哪些？通用模板

**testbench 常用语法（按用途）**

| 用途 | 语法 | 说明 |
|---|---|---|
| 时间 | `` `timescale 1ns/1ps `` | 时间单位 / 精度 |
| 时间 | `#N` | 延迟 N 个时间单位 |
| 时间 | `@(posedge clk)` | 等时钟上升沿 |
| 时间 | `wait(cond)` | 等条件为真 |
| 激励 | `initial begin ... end` | 仿真开始时执行一次 |
| 激励 | `always #10 clk = ~clk;` | 生成时钟（半周期 10ns） |
| 打印 | `$display` / `$write` / `$monitor` | 打印 |
| 打印 | `$time` / `$realtime` | 当前时间 |
| 结束 | `$finish` / `$stop` | 结束 / 暂停仿真 |
| 观察 | `u_dut.sig` | 层级引用访问内部信号 |
| 控制 | `if` / `for` / `while` / `repeat` | 控制流 |
| 变量 | `integer` | 循环计数 |
| 复用 | `task ... endtask` | 封装操作步骤 |

**通用模板**

```verilog
`timescale 1ns / 1ps
module tb_xxx;
    reg clk, rst_n;
    localparam CLK_PERIOD = 20;
    localparam RST_TIME   = 100;
    localparam SIM_TIME   = 20000;

    ram_test u_dut (.clk(clk), .rst_n(rst_n));

    initial clk = 1'b0;
    always #(CLK_PERIOD/2) clk = ~clk;

    initial begin
        rst_n = 1'b0;
        $display("tb start @ %0t", $time);
        #(RST_TIME) rst_n = 1'b1;
        $display("[%0t] rst_n released", $time);
        #(SIM_TIME);
        $display("w_addr=%0d wea=%b", u_dut.w_addr, u_dut.wea);
        $finish;
    end

    integer cyc = 0;
    always @(posedge clk) begin
        cyc = cyc + 1;
        if (cyc <= 10) $display("cyc=%0d w_addr=%0d", cyc, u_dut.w_addr);
    end

    initial begin #(SIM_TIME*2); $display("TIMEOUT"); $finish; end
endmodule
```

**六个固定模块**

1. 时钟生成：`initial clk=0; always #10 clk=~clk;`（50MHz 半周期 10ns；100MHz 用 #5）
2. 复位激励：先拉低，等几个时钟周期（如 #100），再拉高
3. 打印观察：`$display` 一次性、`always @(posedge clk)` 每拍、`$monitor` 变化时
4. 循环验证：`repeat(N) @(posedge clk);` / `for` / `while`
5. 等待事件：`wait(cond)` 比 `#N` 靠谱（不猜时间）
6. 超时保护：`initial begin #N; $display("TIMEOUT"); $finish; end`

**task 封装**

```verilog
task do_reset;
    begin rst_n = 1'b0; #100; rst_n = 1'b1; end
endtask
task wait_clks(input integer n);
    begin repeat(n) @(posedge clk); end
endtask
```

**常见踩坑**

| 坑 | 说明 |
|---|---|
| 激励用 `=` 不用 `<=` | `<=` 留给 RTL 时序逻辑 |
| `initial` 块并行执行 | 不是顺序执行 |
| `$monitor` 挂在时钟上 | 刷屏，只给慢信号用 |
| 忘 `$finish` | 仿真永不结束 |
| 没等复位就测 | 等 `rst_n=1` 后几个时钟再观察 |
| 循环里没等时钟 | 0 时刻算完，无时间流逝 |

**频率换算**：周期 = 1000 ÷ 频率(MHz)；半周期 = 周期 ÷ 2

---

### Q22. 时序约束和引脚约束是什么？怎么写？

**两种约束的区别**

| | 引脚约束 | 时序约束 |
|---|---|---|
| 管什么 | 物理位置（哪个 PIN）、电平标准 | 速度/时间要求（时钟多快） |
| 关键词 | PACKAGE_PIN / IOSTANDARD | create_clock / set_input_delay 等 |
| 不写后果 | 上板不工作（信号跑到别的引脚） | 无法时序分析，可能跑不到频率 |
| 仿真需要吗 | 不需要 | 一般不需要（仿真不带时序） |
| 上板必须吗 | 必须 | 强烈建议 |

**引脚约束（物理约束）**

```tcl
set_property PACKAGE_PIN U18    [get_ports {clk}]
set_property IOSTANDARD LVCMOS33 [get_ports {clk}]
set_property PACKAGE_PIN N15    [get_ports {rst_n}]
set_property IOSTANDARD LVCMOS33 [get_ports {rst_n}]
```

硬件板上引脚焊死，引脚约束 = 芯片物理引脚 ↔ Verilog 端口的映射 + 电平标准。

**时序约束**

```tcl
create_clock -period 20 [get_ports clk]
```

告诉 Vivado clk 是周期 20ns（50MHz）的时钟；据此判断电路能否跑这么快：
布线后延迟 15ns < 20ns → 满足；25ns > 20ns → 报 Timing Violation。

**完整建议写法**

```tcl
# ============ 时序约束 ============
create_clock -period 20 -name clk [get_ports clk]
set_false_path -from [get_ports rst_n]   # 异步复位不用时序分析（可选）
# set_input_delay/-clock clk 2 [get_ports xxx]   有外部器件时加（选填）
# set_output_delay -clock clk 2 [get_ports yyy]

# ============ 引脚约束 ============
set_property PACKAGE_PIN U18  [get_ports {clk}]
set_property IOSTANDARD LVCMOS33 [get_ports {clk}]
set_property PACKAGE_PIN N15  [get_ports {rst_n}]
set_property IOSTANDARD LVCMOS33 [get_ports {rst_n}]
```

**怎么写约束（三种方式）**

1. 手写 XDC 文件：`.srcs/constrs_1/new/xxx.xdc`，每行一条 Tcl 命令，`#` 注释
2. Vivado GUI：Window → I/O Ports 填 PIN/IOSTANDARD；Timing Constraints 向导生成 create_clock
3. Tcl Console 直接敲命令后 File→Save Constraints

**常用命令**

时序约束：
- create_clock：定义时钟
- create_generated_clock：派生时钟（PLL 自动生成，一般不用手写）
- set_input_delay / set_output_delay：输入/输出延迟
- set_false_path：不检查的路径（异步复位等）
- set_max_delay / set_min_delay / set_multicycle_path

引脚约束：
- set_property PACKAGE_PIN <引脚> [get_ports <端口>]
- set_property IOSTANDARD <标准> [get_ports <端口>]
- SLEW / DRIVE / PULLUP / PULLDOWN / CONFIG_VOLTAGE 等 IO 属性

**ram_test.xdc 现状**

```tcl
create_clock -period 20 [get_ports clk]                  # 时序约束：50MHz
set_property IOSTANDARD LVCMOS33 [get_ports {clk}]       # 引脚约束：3.3V
set_property PACKAGE_PIN U18 [get_ports {clk}]           # 引脚约束：U18
set_property IOSTANDARD LVCMOS33 [get_ports {rst_n}]     # 引脚约束：3.3V
set_property PACKAGE_PIN N15 [get_ports {rst_n}]         # 引脚约束：N15
```

已可用；可选补充 -name clk 和 set_false_path。

**一句话总结**：引脚约束 = 信号连哪个物理引脚、什么电平；时序约束 = 电路频率/时间要求。都在 .xdc 里用 Tcl 写。

---

### Q23. 怎么自己设计 FIFO 并像 IP 一样例化？多文件层级怎么组织？

**多文件/层级组织**

同一工程所有加入 Sources 的 .v 文件一起编译，所有 module 互相可见（不需要 include）。靠"例化"连接：

```
fifo_test.srcs/sources_1/new/
├── my_fifo.v      定义一个 module my_fifo（FIFO 设计）
└── fifo_test.v    顶层，例化 my_fifo + 产生读写激励
```

my_fifo.v:

```verilog
module my_fifo #(parameter WIDTH=8, parameter DEPTH=16, parameter ADDR_W=4)(
    input clk, rst_n, wr_en, input [WIDTH-1:0] din,
    input rd_en, output reg [WIDTH-1:0] dout,
    output full, empty
);
```

fifo_test.v:

```verilog
my_fifo #(.WIDTH(8), .DEPTH(16), .ADDR_W(4)) u_my_fifo (
    .clk(clk), .rst_n(rst_n), .wr_en(wr_en), .din(din),
    .rd_en(rd_en), .dout(dout), .full(full), .empty(empty)
);
```

机制和例化 IP（ram_ip/rom_ip/ila）完全一样，区别只是 IP 是 Vivado 生成的模块，自己是手写的。

**参数化 = IP 可配置的本质**

`parameter WIDTH/DEPTH/ADDR_W` 在例化时可用 `#(.WIDTH(16), .DEPTH(64))` 改，等价于 IP 配置界面填的参数。

**经典同步 FIFO 设计（已写入 fifo_test 工程 my_fifo.v）**

```verilog
module my_fifo #(
    parameter WIDTH  = 8,
    parameter DEPTH  = 16,        // 必须为 2 的幂
    parameter ADDR_W = 4          // log2(DEPTH)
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
    reg [WIDTH-1:0] mem [0:DEPTH-1];
    reg [ADDR_W:0]  wr_ptr;   // 多 1 位
    reg [ADDR_W:0]  rd_ptr;

    assign empty = (wr_ptr == rd_ptr);
    assign full  = (wr_ptr[ADDR_W] != rd_ptr[ADDR_W]) &&
                   (wr_ptr[ADDR_W-1:0] == rd_ptr[ADDR_W-1:0]);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) wr_ptr <= {(ADDR_W+1){1'b0}};
        else if (wr_en && !full) begin
            mem[wr_ptr[ADDR_W-1:0]] <= din;
            wr_ptr <= wr_ptr + 1'b1;
        end
    end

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
```

**设计要点**

| 点 | 说明 |
|---|---|
| mem [0:DEPTH-1] | 存储数组，综合为 LUTRAM/BRAM |
| wr_ptr/rd_ptr 多 1 位 | ADDR_W+1 位，MSB 用于区分满/空 |
| empty = 指针相等 | 读写指针完全相同即空 |
| full = 低 ADDR_W 位相同且 MSB 不同 | 指针绕一圈即满 |
| 写条件 wr_en && !full | 满时不写，防止覆盖 |
| 读条件 rd_en && !empty | 空时不读，防止读垃圾 |
| dout <= mem[...] | 同步读，1 拍延迟 |

经典写法来自 Clifford Cummings 的 FIFO 论文。

**当前 fifo_test 工程**

- `my_fifo.v`：自己设计的参数化同步 FIFO（verilator lint 0 警告）
- `fifo_test.v`：顶层，例化 my_fifo，用计数器产生 前16拍写 / 后16拍读 激励，引出 dout_o/full_o/empty_o/wr_en_o/rd_en_o
- `fifo_test.xdc`：create_clock 20ns + clk U18 / rst_n N15 / dout_o[0:3] LED 引脚
- 教程的 `fifo_ip` IP 保留在工程中可对比

**在 Vivado 里加文件**

Sources 面板 → 右键 Design Sources → Add Sources → Create File / Add File。xpr 已登记 my_fifo.v 与 fifo_test.xdc。

---

### Q24. RAM IP 和 `reg [W-1:0] mem [0:D-1]` 有什么区别？为什么数组是 `[0:DEPTH-1]` 不是 `[DEPTH-1:0]`？

**一、RAM IP vs 自己写 reg 数组**

关键：两者是同一类硬件的两种层级。`reg [15:0] mem [0:511];` 经过综合会被工具自动映射成 FPGA 的存储资源（Block RAM 硬核 或 LUTRAM/分布式 RAM）。RAM IP（Block Memory Generator）则是 Vivado 生成好的、参数配置明确的 BRAM 实例。底层都是 BRAM。

| 项 | 自己写 reg mem | RAM IP |
|---|---|---|
| 底层 | 自动推断 BRAM/LUTRAM | 明确 BRAM 硬核 |
| 双端口 | 要自己写两套读写 | 配置即可（Simple Dual Port） |
| 字节写使能 | 自己拆 | IP 支持 |
| 输出寄存器 | 自己加 | IP 内置选项 |
| 写模式 READ_FIRST/WRITE_FIRST/NO_CHANGE | 自己搞清楚 | 可选+文档 |
| ECC/校验 | 无 | 部分器件支持 |
| 性质 | 行为描述，靠工具推断 | 明确例化，参数可控 |
| 代码量 | 少（几行） | 例化 + xci 配置 |
| 可移植性 | 通用 Verilog，换厂商可行 | 锁死 Xilinx IP |

本实验具体区别：ram_ip 是 Simple Dual Port（A 口写、B 口读，两端口独立）。my_fifo 里的 mem 只是单个数组，写 `mem[wr_ptr] <= din` 和读 `dout <= mem[rd_ptr]` 在同一时钟的 two always 里，是单端口复用写法，不一定生成双口 BRAM；深度 16×8bit 很可能推断为 LUTRAM 而非 BRAM。

选择建议：

| 场景 | 用哪个 |
|---|---|
| 学习/通用/要移植 | reg mem 自己写（FIFO 内部适合） |
| 大容量、明确双口、字节写使能、性能确定 | IP |
| 教程教 IP 流程 | 保留 IP |

**二、为什么 mem 是 `[0:DEPTH-1]` 而不是 `[DEPTH-1:0]`**

两种括号是不同的东西：

```verilog
reg [WIDTH-1:0] mem [0:DEPTH-1];
     └──┬──┘        └──┬──┘
   元素位宽（向量范围）  数组下标范围
```

- 向量位宽惯例降序 `[WIDTH-1:0]`：bit7..bit0，高位在左。`[0:7]` 虽合法但极不推荐，易和移位/拼接操作混错。
- 数组下标惯例升序 `[0:DEPTH-1]`：从 0 开始，像 C 的 arr[0..511]。`mem[15:0]` 也合法（下标 15~0 仍访问 mem[15]..mem[0]），但没人这么写。

| 位置 | 写法 | 方向 | 原因 |
|---|---|---|---|
| 向量声明 reg [W-1:0] | 降序 | 高位在左→低位在右 | 位拼接/移位符合直觉 |
| 数组声明 mem [0:D-1] | 升序 | 下标从 0 开始 | 对应 mem[0]..mem[511] |

示例：`reg [7:0] mem [0:15];` = 16 个 8 位元素；mem[0]..mem[15]，每个 8 位，mem[3][7] 是 mem[3] 最高位。

---

### Q25. AXI 的 outstanding 是什么？怎么测线路延迟？outstanding 怎么配？

**一、Outstanding 是什么**

Outstanding = 已发出请求但还没收到响应的事务数量（in-flight transactions / 未完成请求数）。

```
Master ──AR──► Slave     在途 1 个
Master ──AR──► Slave     在途 2 个
Master ──AR──► Slave     在途 3 个
Master ◄──R─── Slave     1 个完成，在途剩 2 个
```

"允许的 outstanding 数" = Master 最多能同时在途多少个请求。

- outstanding=1：发一个必须等响应回来才能发下一个，串行，延迟完全暴露
- outstanding=4：可以连续发 4 个请求再等，流水线，隐藏延迟
- outstanding=16：连续发 16 个

为什么重要（带宽利用率）：一次读请求到响应要往返延迟（如 200ns）：
- outstanding=1：200ns 只传 1 个数据
- outstanding=16：延迟被 16 个请求分摊，吞吐上来

小事务带宽低的一大原因就是 outstanding 太浅。

**二、怎么知道一条线路上的延迟**

延迟 = 从发出请求到收到响应的往返时间，单位 ns 或时钟周期。

方法1：RTL/testbench 里加时间戳测（最准）

```verilog
realtime t_req, latency;
always @(posedge clk) begin
    if (arvalid && arready) t_req = $realtime;
    if (rvalid && rready && rlast) begin
        latency = $realtime - t_req;
        $display("latency = %0.1f ns", latency);
    end
end
```

方法2：ILA 抓 arvalid/arready 和 rvalid，差值 × 时钟周期 = 延迟（上板时）

方法3：Vivado Report Timing 只能看芯片内逻辑延迟（几十 ns），不含 DDR/外设往返

方法4：查文档/实测典型值
| 路径 | 典型延迟 |
|---|---|
| PL→PL AXI 直连 | 几~十几 ns |
| PL↔DDR（经 PS HP 口） | 几十~100+ ns |
| 经 AXI Interconnect | + 若干周期/从机端口 |
| 外部 DDR 访问 | 100~200 ns |

最靠谱用方法1/2 实测。

**三、Outstanding 怎么配、配多少**

配置位置：
- AXI Interconnect IP：双击 → Advanced → Read/Write Outstanding / Outstanding Depth
- DMA IP（AXI DMA/VDMA）：Max Burst Size、通道数、buffer length 等内部参数
- 自己写 AXI Master：由代码同时发几个请求 + ID 位宽决定
- PS 端：Zynq7 PS IP 的 PS-PL Configuration / HP Slave Port

公式（AXI_Protocol_Complete_Guide.md 12.3 节）：

```
理想 outstanding 深度 = 往返延迟 / 单次传输时间
例：往返延迟 200ns，单次传输 2ns (64字节@500MHz)
    → 理想 = 200/2 = 100，实际考虑资源选 16~32
```

带宽利用率经验：深度1→~1%，4→~20%，16→~80%，32→~95%

实际流程：
1. 测延迟 L
2. 算单次传输时间 T = Burst字节数 / 频率
3. 理想深度 = L / T
4. 实际选 min(理想, 硬件上限)，常见 4/8/16/32
5. 实测带宽，不够再加深

ID 位宽约束：outstanding 数 ≤ 2^(ID位宽)
ID 2位→最多4；4位→最多16；8位→最多256

---

### Q26. 同步 FIFO 和异步 FIFO 的区别？怎么自己设计一个异步 FIFO 作为 IP 用在项目里？

**一、同步 FIFO 和异步 FIFO 的区别**

一句话：**同步 FIFO 只有一个时钟；异步 FIFO 有两个独立时钟（写时钟 wr_clk、读时钟 rd_clk），核心要解决跨时钟域指针比较和存储数据传递问题。**

| 对比项 | 同步 FIFO | 异步 FIFO |
|---|---|---|
| 时钟 | 读写共用一个 clk | 写 wr_clk、读 rd_clk，互相异步 |
| 指针比较 | 直接比较 wr_ptr/rd_ptr | 不能直接比较，必须跨时钟域同步 |
| 指针编码 | 普通二进制 | 通常用格雷码（Gray code） |
| 空/满判断 | 同域直接判断 | 写域用同步后的读指针判满，读域用同步后的写指针判空 |
| 存储 | 单时钟写、单时钟读 | 写口归 wr_clk，读口归 rd_clk，需双时钟 BRAM/双口 RAM |
| 设计难度 | 低 | 高（CDC、亚稳态、格雷码、同步延迟） |
| 典型用途 | 同域流水线缓冲 | 跨时钟域数据传递（如 50MHz 到 100MHz） |

**为什么异步 FIFO 必须处理跨时钟域**

假设写时钟 50MHz，读时钟 100MHz。写指针 wr_ptr 由 wr_clk 驱动，直接拿去读时钟域比较 empty，因为两个时钟沿没有固定相位关系，wr_ptr 可能在读时钟采样时刚好变化，读到的值不确定（亚稳态）。所以必须先把 wr_ptr 用两级触发器同步到 rd_clk 域再用。

同理，读指针 rd_ptr 要同步到 wr_clk 域后，才能用来判断 full。

**二、异步 FIFO 的核心设计原理**

1. **格雷码指针**

二进制指针加 1 时可能多位同时翻转（如 011->100 三位变），跨时钟域采样时可能采到中间错误值。格雷码相邻值只有 1 位变化，跨时钟域采样时要么是旧值、要么是新值，不会出现错误中间值。

二进制转格雷码：

```
gray = binary ^ (binary >> 1)
```

**2. 指针多 1 位**

和同步 FIFO 一样，指针位宽 ADDR_W+1，最高位用于区分满/空。但异步 FIFO 满/空判断在格雷码下变成：

- **空**：wr_ptr_gray == rd_ptr_gray（同步到读域的写指针和读指针相等）
- **满**：高两位相反，其余位相同。即：
  `wr_ptr_gray[N:N-1] != ~rd_ptr_gray[N:N-1]`（N=ADDR_W）且低位相同

写成 Verilog：

```verilog
// 空（读时钟域）
assign empty = (wr_ptr_gray_sync2_rd == rd_ptr_gray);

// 满（写时钟域）
assign full = (wr_ptr_gray[ADDR_W:ADDR_W-1] == ~rd_ptr_gray_sync2_wr[ADDR_W:ADDR_W-1]) &&
              (wr_ptr_gray[ADDR_W-2:0] == rd_ptr_gray_sync2_wr[ADDR_W-2:0]);
```

注意：满判断的同步读指针是读域指针同步到写域的结果；空判断的同步写指针是写域指针同步到读域的结果。两边都不能直接用对方域的原指针。

**3. 两级同步器**

跨时钟域指针必须打两拍（two-flop synchronizer）：

```verilog
always @(posedge rd_clk or negedge rst_n) begin
    if (!rst_n) begin
        wr_ptr_gray_rd_ff1 <= 0;
        wr_ptr_gray_rd_sync <= 0;
    end else begin
        wr_ptr_gray_rd_ff1  <= wr_ptr_gray;
        wr_ptr_gray_rd_sync <= wr_ptr_gray_rd_ff1;
    end
end
```

写域同步 rd_ptr_gray 同理。

**4. 存储部分**

异步 FIFO 的 mem 必须是**双时钟存储**：写端用 wr_clk 写，读端用 rd_clk 读。Verilog 写法：

```verilog
reg [WIDTH-1:0] mem [0:DEPTH-1];

always @(posedge wr_clk) begin
    if (wr_en && !full)
        mem[wr_ptr[ADDR_W-1:0]] <= din;
end

always @(posedge rd_clk) begin
    if (rd_en && !empty)
        dout <= mem[rd_ptr[ADDR_W-1:0]];
end
```

综合工具看到这种"一端 wr_clk 写、一端 rd_clk 读"的 reg 数组，通常会推断成简单双口 BRAM（Simple Dual Port BRAM）。但要注意：

- 为了稳定推断 BRAM，最好给数组加 `(* ram_style = "block" *)` 属性，并避免复位整个 mem。
- 异步 FIFO 的读写地址都可能跨时钟域变化，Vivado 会对这块做 CDC 检查。用 BRAM 原语或 IP 是最稳的；用 reg 数组推断有可能生成 LUTRAM，LUTRAM 不能直接双时钟，仿真能过但综合/实现可能出问题或报错。

**三、完整异步 FIFO 代码**

```verilog
`timescale 1ns / 1ps
module async_fifo #(
    parameter WIDTH  = 8,
    parameter DEPTH  = 16,
    parameter ADDR_W = 4
)(
    input  wire             wr_clk,
    input  wire             wr_rst_n,
    input  wire             wr_en,
    input  wire [WIDTH-1:0] din,
    output wire             full,

    input  wire             rd_clk,
    input  wire             rd_rst_n,
    input  wire             rd_en,
    output reg  [WIDTH-1:0] dout,
    output wire             empty
);

    reg [WIDTH-1:0] mem [0:DEPTH-1];

    reg [ADDR_W:0] wr_ptr_bin, rd_ptr_bin;
    reg [ADDR_W:0] wr_ptr_gray, rd_ptr_gray;

    // 跨时钟域同步寄存器
    reg [ADDR_W:0] rd_ptr_gray_sync1_wr, rd_ptr_gray_sync2_wr;
    reg [ADDR_W:0] wr_ptr_gray_sync1_rd, wr_ptr_gray_sync2_rd;

    // 二进制转格雷码
    wire [ADDR_W:0] wr_ptr_bin_next = wr_ptr_bin + ((wr_en && !full)  ? {{ADDR_W{1'b0}}, 1'b1} : {(ADDR_W+1){1'b0}});
    wire [ADDR_W:0] rd_ptr_bin_next = rd_ptr_bin + ((rd_en && !empty) ? {{ADDR_W{1'b0}}, 1'b1} : {(ADDR_W+1){1'b0}});
    wire [ADDR_W:0] wr_ptr_gray_next = wr_ptr_bin_next ^ (wr_ptr_bin_next >> 1);
    wire [ADDR_W:0] rd_ptr_gray_next = rd_ptr_bin_next ^ (rd_ptr_bin_next >> 1);

    // ---------------- 写时钟域 ----------------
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
```

注意：上面是经典双口异步 FIFO 的写法。写指针的 next 由 wr_en && !full 决定，读指针 next 由 rd_en && !empty 决定；两边的 full/empty 都是"滞后"的信号，因为对端指针要经过两级同步器才能看到，这会导致异步 FIFO 实际可用深度略小于 DEPTH（最多 DEPTH-2 左右），这是异步 FIFO 的正常代价。

**四、怎么把它当 IP 一样用在项目里**

和 Q23 的同步 FIFO 完全一样的流程：

1. 在 Vivado 工程 Sources 里 Add Sources → Create File，文件名 `async_fifo.v`，把上面代码放进去。
2. 顶层文件里例化：
```verilog
async_fifo #(
    .WIDTH  (8),
    .DEPTH  (16),
    .ADDR_W (4)
) u_async_fifo (
    .wr_clk  (wr_clk),
    .wr_rst_n(wr_rst_n),
    .wr_en   (wr_en),
    .din     (din),
    .full    (full),
    .rd_clk  (rd_clk),
    .rd_rst_n(rd_rst_n),
    .rd_en   (rd_en),
    .dout    (dout),
    .empty   (empty)
);
```
3. 时钟约束：两个时钟都要 create_clock，比如：
```tcl
create_clock -period 20.000 -name wr_clk [get_ports wr_clk]
create_clock -period 10.000 -name rd_clk [get_ports rd_clk]
```
4. 引脚约束按实际管脚加。
5. 顶层激励/testbench 中两个时钟独立产生，读写速率不同，验证跨时钟域工作是否正常。

**五、用 reg 数组还是 BRAM 原语？**

| 方案 | 优缺点 |
|---|---|
| reg 数组 + 综合推断 | 代码简单，可移植；但时钟域跨接不稳时可能推断失败或结果不理想；小深度易推断为 LUTRAM，LUTRAM 不宜双时钟 |
| 例化 Xilinx `blk_mem_gen` 配置成 Simple Dual Port、独立时钟 | 容量大、稳定、时序好；多一个 IP 依赖，但更接近真实项目 |
| 用 Xilinx FIFO Generator IP | 功能全（异步 FIFO、FWFT、almost_full/empty 等），但 Vivado 生成网表不可读，学习时可以对比自己的实现 |

建议学习时先自己写 `async_fifo.v` 跑仿真（用两个不同频率时钟），理解原理；项目里要稳定、要时序收敛时，大容量异步 FIFO 可以用 BRAM 做存储 + 自己写格雷码指针逻辑，或者直接用 FIFO Generator 的 Independent Clocks 模式。

**六、同步 vs 异步怎么选**

| 场景 | 选择 |
|---|---|
| 同一个时钟域缓冲数据 | 同步 FIFO |
| 跨时钟域传数据，比如 50MHz 采集 → 100MHz 处理 | 异步 FIFO |
| 速率匹配、突发吸收 | 异步 FIFO 也可以，只要读写时钟不同 |
| 需要 almost_full / almost_empty / 可编程满 | FIFO Generator IP 或自己扩展 |

**七、常见坑**

1. 直接用不经过两级同步的 wr_ptr 判 empty，或者用二进制指针判满/空 —— 跨时钟域比较会错。
2. 用二进制指针做同步 —— 多位翻转导致采到非法中间态；必须用格雷码。
3. 满判断只比较多一位（以为是同步 FIFO 的 full 逻辑）—— 异步 FIFO 用格雷码时满判断是"高两位相反"。
4. 读写复位不同步或只复位一边 —— 建议两边复位同时释放或按各自时钟域释放，否则 FIFO 状态不确定。
5. reg 数组被综合成 LUTRAM 却用于双时钟 —— 需检查综合报告，用 BRAM 属性或换 BRAM IP。
6. 读数据输出打拍时机：本设计 dout 是同步读 1 拍延迟；若项目需要 FWFT（First Word Fall Through，空时输出也有数据），需要额外设计输出寄存器/预取。

**八、在 fifo_test 工程里的落地文件**

| 文件 | 说明 |
|---|---|
| `workspace/fifo_test/fifo_test.srcs/sources_1/new/async_fifo.v` | 自己设计的异步 FIFO，参数 WIDTH/DEPTH/ADDR_W，Verilator lint 0 警告 |
| `workspace/fifo_test/fifo_test.srcs/sim_1/new/tb_async_fifo.v` | testbench：wr_clk 50MHz / rd_clk ~142.8MHz（故意非整数倍异步），写 100 个数据、读端校验顺序 |

已用 Vivado 2024.1 xsim 仿真验证通过（写 100 个、读 100 个、0 错误）。testbench 的关键点在读端验证：因为 dout 是同步读 1 拍延迟，检查数据时要对"上一拍读使能且非空"的那一拍对应的 dout 进行比对。

上板/综合时记得：

- 顶层两个时钟都要加 create_clock，并加 `set_clock_groups -asynchronous -group wr_clk -group rd_clk`（告诉工具两个时钟异步，不做跨域时序分析）
- 可用 `report_cdc` 检查跨时钟域路径是否只剩两级同步器
- 先用小深度（16×8）仿真学原理，项目里需要大容量时把 mem 换成 Block Memory Generator（Simple Dual Port、独立时钟）或直接用 FIFO Generator 的 Independent Clocks 模式对比。

---

### Q27. 同步 FIFO 和异步 FIFO 的设计思路是什么？怎么培养硬件/IC 设计思维？

**一、先想清楚：FIFO 到底在解决什么问题**

FIFO = First In First Out，本质是**生产者和消费者之间的弹性缓冲**。硬件里常遇到两种矛盾：

1. **速率不匹配**：生产者一边突发 100MB/s、一边歇着；消费者匀速 50MB/s。没有缓冲就丢数据，有 FIFO 就能吸收突发。
2. **时钟不同步**：生产者用 clk_a，消费者用 clk_b，两个时钟频率/相位没有关系。数据不能直接传，需要"交接台"——异步 FIFO 就是这个交接台。

所以设计思路的起点不是写代码，而是把问题抽象成这三个问题：

| 问题 | 硬件答案 |
|---|---|
| 数据放哪 | 存储体（寄存器 / LUTRAM / BRAM / SRAM） |
| 怎么知道放哪、取哪 | 读/写指针（环形缓冲区） |
| 怎么知道满/空 | 指针关系（多一位指针、计数器，或格雷码比较） |
| 接口怎么握手 | wr_en/full、rd_en/empty |
| 读延迟多少 | 同步读 1 拍，或 FWFT（首字提前输出） |

**这就是所有 FIFO 的统一骨架。同步和异步的差异只在"指针能不能直接比较"这一点上展开。**

**二、同步 FIFO 的设计思路（一步一步推导）**

**1. 环形缓冲区 = 存储 + 两个指针**

把存储看成一个环：写下标和读下标各自从 0 递增到 DEPTH-1 再回到 0。数据放在 `mem[wr_ptr]`，从 `mem[rd_ptr]` 取出。不需要搬移数据，只要移动两个指针。

**2. 为什么要多 1 位指针？**

DEPTH=16 时地址需要 4 位，但只用 4 位无法区分"满"和"空"：写指针追上读指针时（`wr_ptr == rd_ptr`）既可能是空（刚复位/刚读完），也可能是满（写满一圈）。所以指针用 **ADDR_W+1 = 5 位**：

- 低 4 位是真实地址（0~15）；
- 最高位表示"绕了一圈"。

```
空：wr_ptr == rd_ptr                         （完全相等）
满：wr_ptr[4] != rd_ptr[4] 且
    wr_ptr[3:0] == rd_ptr[3:0]              （低4位相同，最高位相反）
```

比如 DEPTH=16：刚写完第 16 个数据时 wr_ptr=1_0000（最高位=1，低4位=0），rd_ptr=0_0000，低 4 位相同、最高位相反 → 满。

**3. 另一种思路：计数器方案**

不用多出来的 MSB，加一个计数器 `count`：

```verilog
// 每次写 count+1，每次读 count-1，同时读写 count 不变
assign full  = (count == DEPTH);
assign empty = (count == 0);
```

| 方案 | 优点 | 缺点 |
|---|---|---|
| 指针多 1 位 | 指针不用做减法，比较浅；天然处理 2 的幂深度 | 深度必须为 2 的幂 |
| 计数器 | 深度任意（非 2 的幂也行）；直观 | 需要加/减法器，计数器位宽 = log2(DEPTH+1)，面积略大 |

**4. 空满标志：组合逻辑还是打拍寄存器输出？**

- 组合比较（我们 my_fifo 的写法）：`assign full = ...`。逻辑浅，但组合路径直接连到下游逻辑，频率高时可能成为关键路径。
- 寄存器输出（工业界/标准 IP 常用）：在时钟沿根据**下一拍指针**计算 full_next/empty_next 并打一拍输出。下游只看到寄存器输出，时序更好。代价是标志信号多 1 拍延迟，需要正确推导 next-state，不能直接拿当前指针比较。

标准写法（Clifford Cummings 风格）：

```verilog
wire [ADDR_W:0] wr_ptr_next = wr_ptr + (wr_en && !full);
wire [ADDR_W:0] rd_ptr_next = rd_ptr + (rd_en && !empty);
wire full_next  = (wr_ptr_next[ADDR_W] != rd_ptr_next[ADDR_W]) &&
                  (wr_ptr_next[ADDR_W-1:0] == rd_ptr_next[ADDR_W-1:0]);
always @(posedge clk or negedge rst_n)
    if (!rst_n) full <= 1'b0;
    else        full <= full_next;
```

**5. almost_full / almost_empty：让上游提前刹车**

真实系统里，上游从看到 full 到真正停止写可能还有 1~2 拍（寄存器打拍、组合逻辑延迟）。如果等到 full 才停，最后两拍写不进去就丢了。所以提前产生"快满了"信号给上游做流控：

```verilog
// 比如剩余空位 <= 2 时拉高 almost_full
assign almost_full = (wr_ptr - rd_ptr_sync >= DEPTH - 2);
```

`empty` 侧的 almost_empty 同理，用于提前通知下游准备读。AXI Stream 的 skid buffer、DMA 的 backpressure 都是这个思路。

**6. 读模式：标准读 vs FWFT（首字直通）**

| 模式 | 行为 | 实现 |
|---|---|---|
| 标准读（Standard） | rd_en 后下一拍 dout 才有效，有 1 拍延迟 | `if (rd_en && !empty) dout <= mem[rd_ptr]`（我们的 my_fifo 就是这种） |
| FWFT（First Word Fall Through） | 只要 !empty，dout 已经是当前第一个数据，不需要等 rd_en；rd_en 表示"消费掉这个数据、指向下一个" | 在存储读口后加一个输出寄存器/预取寄存器（skid/prefetch），empty 延后一拍更新 |

FWFT 对下游友好多（像 valid/ready 握手），Xilinx FIFO Generator 可选，AXI 系列接口基本都用 FWFT 语义。实现要小心"空时预取、满时同拍读写"的边界。

**7. 同时读写 / 边界条件**

同步 FIFO 在同一拍读写是允许的（不同地址）；但：

- 满时：即使同拍有读，写仍被拒绝（除非设计成"满时同拍读写可写"的 look-ahead 逻辑）；
- 空时：即使同拍有写，读仍被拒绝（除非实现 bypass / show-ahead）。

边界条件就是设计的核心，一个 FIFO 是否靠谱就看这几种角落情况：满写、空读、同拍读写、满时同拍读写、复位在满/空时、指针回绕到 0。

**8. 存储实现选择**

| 深度/位宽 | 通常推断成 | 说明 |
|---|---|---|
| 很小（如 16×8） | 寄存器 / LUTRAM / 分布式 RAM | 我们 my_fifo 的 16×8 多半是 LUTRAM |
| 较大（>1KB） | BRAM（Block RAM） | 单/双时钟独立 |

Vivado 里看综合报告里的 RAM 推断类型，可用 `(* ram_style = "block" *)` 或 `"distributed"` 属性强制指定。读写冲突模式有 READ_FIRST / WRITE_FIRST / NO_CHANGE，BRAM IP 里可选。

**三、异步 FIFO 的设计思路（同步 FIFO + 跨时钟域的约束）**

异步 FIFO 的唯一新问题是：**写指针在 wr_clk 域，读指针在 rd_clk 域，两个域要互相看对方的指针来判断满/空，但直接跨域采样是危险的。** 设计就围绕这个展开。

**1. 为什么不能直接把二进制指针同步过去？**

两个原因：

- **亚稳态**：目标域触发器采样时，源信号正在跳变，可能采到不确定电平（既不是 0 也不是 1，或输出延迟不定）。
- **多比特不一致**：二进制指针加 1 可能多位同时翻转，例如 `011 -> 100` 三位都变。三根线物理延迟略有不同，目标域可能采到 `011`、`100` 之间的任意组合（如 `111`、`000`），得到一个**根本不存在**的指针值，从而错误判断满/空。

**2. 解决：格雷码 + 两级同步器**

- 格雷码让指针每次变化**只有 1 位翻转**；
- 目标域用**两级触发器同步**每个比特。

既然一次只有 1 位在变，采样时最坏情况就是这一位处于亚稳态，读到的是旧值或新值，指针要么是旧指针、要么是新指针，依然合法，不会出现多比特乱码。

二进制转格雷码：`gray = bin ^ (bin >> 1)`。3 位格雷码表：

| bin | gray |
|---|---|
| 000 | 000 |
| 001 | 001 |
| 010 | 011 |
| 011 | 010 |
| 100 | 110 |
| 101 | 111 |
| 110 | 101 |
| 111 | 100 |

**3. 格雷码下满/空怎么判断（推导）**

指针还是 N+1 位（N=ADDR_W，DEPTH=2^N）。

- **空**（读域）：读指针追上写指针 → 同步过来的写格雷指针 == 读格雷指针。
- **满**（写域）：先看二进制：满时 `wr_bin = {~rd_bin[N], rd_bin[N-1:0]}`（最高位相反、低 N 位相同）。转成格雷码：
  - 格雷码最高位 = 二进制最高位；
  - 格雷码次高位 = 二进制最高位 XOR 次高位；
  - 所以二进制最高位翻转会同时翻转格雷码的**最高两位**，其余位不变。
  - 因此满条件：`wr_gray[N:N-1] == ~rd_gray_sync[N:N-1]` 且 `wr_gray[N-2:0] == rd_gray_sync[N-2:0]`。

例：DEPTH=8（N=3），指针 4 位。rd_bin=0000 → rd_gray=0000；满时 wr_bin=1000 → wr_gray=1100。检查：高两位取反 `00 -> 11`，低两位保持 `00` → `1100` ✅。

**4. 两级同步器与 CDC 约束**

```verilog
// 读指针（格雷码）同步到写时钟域
always @(posedge wr_clk or negedge wr_rst_n)
    if (!wr_rst_n) begin
        rd_ptr_gray_sync1_wr <= 0;
        rd_ptr_gray_sync2_wr <= 0;
    end else begin
        rd_ptr_gray_sync1_wr <= rd_ptr_gray;          // 第一级：可能亚稳态
        rd_ptr_gray_sync2_wr <= rd_ptr_gray_sync1_wr; // 第二级：输出给逻辑用
    end
```

- 只用第二级输出做满判断，第一级输出不参与任何逻辑。
- 同步器链中间不能插入组合逻辑（会破坏"给亚稳态收敛时间"的前提）。
- FPGA 综合时给同步寄存器加 `(* ASYNC_REG = "TRUE" *)` 属性，让工具把它们放在相邻位置并禁止优化/搬移。
- 时序约束：`set_clock_groups -asynchronous -group [get_clocks wr_clk] -group [get_clocks rd_clk]`，或用 `set_max_delay -datapath_only` 限制格雷指针总线的偏斜（skew），保证多根指针线到达目标域的时间差小于一个源时钟周期。
- ASIC 里：用专门的低亚稳态概率同步单元（库里的 synchronizer cell），手动例化 + `dont_touch`；CDC 由专用工具（SpyGlass CDC / Questa CDC）做结构性检查，不能只靠仿真——亚稳态仿真里根本不会出现。

**5. 同步延迟的代价：满/空是"保守"的**

因为读指针要打两拍才到写域：

- 写域看到的读指针是"旧"的 → 以为还没读 → **提前报满**（实际可能还有空位）；
- 读域看到的写指针也是"旧"的 → 以为还没写 → **提前报空**（实际数据已经写进去了）。

所以异步 FIFO 的可用深度略小于 DEPTH（一般会少 2~3 个位置，取决于两个时钟频率比），这是安全的代价：**所有标志只会偏向"满/空"，不会发生溢出/读空**。工程上要容量时把 DEPTH 选大一点。

**6. 存储：双时钟 RAM**

写口时钟 wr_clk，读口时钟 rd_clk。FPGA 里用 BRAM（Simple Dual Port、独立时钟）最稳；ASIC 里用双口 SRAM 或 1R1W 寄存器堆。用 `reg` 数组推断时要注意综合可能推断成 LUTRAM，而 LUTRAM 不能独立双时钟。`mem` 用本地域的二进制指针低 N 位寻址，格雷码只用于跨域传指针。

**7. 复位**

两边复位最好各自在自己的时钟域里做"异步置位、同步释放"（reset synchronizer），避免复位释放时刻不满足 recovery/removal 时序。常见做法是外部一个异步复位，进两个时钟域各经两级同步后产生 wr_rst_n / rd_rst_n；不要只复位一侧——一侧指针归零、另一侧没归零，满/空状态会错乱。复位只清指针和 `dout`，**不要复位整个 mem**（否则无法综合成 BRAM）。

**8. 设计边界/容量怎么估**

系统层面：如果写入连续不断，消费者较慢，FIFO 需要的深度不仅要吸收突发，还要覆盖"下游看到 almost_full → 停止上游"这段往返延迟里继续写进来的数据量：

```
所需额外深度 ≥ (同步延迟 × 下游时钟周期 + 上游响应周期) / 数据率
```

这就是为什么真实项目里 FIFO 深度很少是随手填的，而是按速率、时钟频率、仲裁延迟算出来的。

**9. 异步 FIFO 的替代方案**

| 场景 | 方案 |
|---|---|
| 高吞吐多 bit 数据流跨时钟域 | 异步 FIFO（格雷码指针） |
| 低频控制信号/少量数据 | 握手同步（req/ack toggle + 两级同步）或脉冲同步 |
| 同频/同源但有固定相位关系 | 同步 FIFO / 简单打拍 |
| 复位信号 | 复位同步器 |

理解这些方案的适用边界，比只会写异步 FIFO 更重要——这就是硬件设计的取舍思维。

**四、硬件/IC 设计思维怎么培养**

**1. 设计流程本身（拿到需求到验证收敛）**

```
需求/接口 → 数据通路 vs 控制通路拆分 → 时序图/状态表
→ RTL（先写能跑的最小版本）→ 边界条件清单逐条验证
→ 定向 TB + 随机 TB + 参考模型比对 + SVA 断言 + 覆盖率
→ lint → 综合（看时序/面积/资源报告）→ CDC 检查
→ 约束（SDC/XDC）→ 实现/STA → 上板或后仿
```

每个环节问自己三个问题：**功能对不对？时序够不够？资源/功耗合不合理？**

**2. 硬件思维的核心习惯**

| 习惯 | 含义 |
|---|---|
| 先画时序图再写代码 | 每个时钟沿信号怎么变，写之前想清楚 |
| 组合 vs 时序分离 | always @(*) 只算下一状态，always @(posedge clk) 只寄存；避免 latch |
| 非阻塞 `<=` 用在时序块，阻塞 `=` 用在组合块 | 防止仿真竞争、综合不一致 |
| 接口用 valid/ready 握手 | 比"我一直发"更健壮的模块边界，易组合、易验证 |
| 想清楚复位策略 | 哪些寄存器要复位、同步复位还是异步复位、复位的释放时序 |
| 拍数预算 | 每个模块几拍延迟、吞吐 1 拍几个数据，提前算好 |
| 边界条件优先 | 空、满、同拍读写、复位、回绕、跨域，这些才是 bug 聚集地 |
| 断言（SVA）验证不变量 | 比如 FIFO 的 `full && wr_en |=> 不丢数据`、格雷码相邻只变 1 位 |
| 参考模型/scoreboard | TB 里用行为级队列（动态数组）作为黄金模型，和 RTL 输出逐拍比对 |
| 看报告不靠感觉 | 综合后看利用率、时序、CDC 报告，而不是"仿真过了就完了" |

**3. 从 FIFO 延伸的经典硬件模块（建议按序练手）**

1. 同步 FIFO（多 1 位指针、计数器两种写法，都写）
2. 加 almost_full/almost_empty、FWFT 预取输出寄存器
3. 异步 FIFO（不同频率比：快写慢读、慢写快读、近似同频异相）
4. valid/ready 握手与 skid buffer（1 拍弹性缓冲，理解反压）
5. 同步器：单 bit 两级同步、脉冲同步、请求-应答握手、复位同步器
6. 小型 AXI Stream 寄存器片（register slice）/ 简单的 AXI4-Lite 从机
7. 状态机：UART 发送/接收、SPI、I2C
8. 更综合：AXI DMA 数据通路（异步 FIFO 跨 PS/PL 时钟）、简单仲裁器

**4. 推荐资料**

| 类别 | 资料 |
|---|---|
| FIFO 圣经 | Clifford Cummings, *Simulation and Synthesis Techniques for Asynchronous FIFO Design* (SNUG 2002)；以及他的同步 FIFO、CDC 系列论文 |
| 数字设计基础 | Harris & Harris, *Digital Design and Computer Architecture*；Weste & Harris, *CMOS VLSI Design* |
| 综合与时序 | Bhatnagar, *Advanced ASIC Chip Synthesis*；Bhasker & Chadha, *Static Timing Analysis for Nanometer Designs* |
| 验证 | Sutherland, *RTL Modeling with SystemVerilog for Simulation and Synthesis*；SVA 相关手册 |
| CDC | Cummings 的 CDC 论文；SpyGlass CDC 方法学文档；Xilinx UG903（约束）、UG949（方法学） |

**5. FPGA 学习到 IC 设计的衔接**

| 概念 | FPGA（你现在） | ASIC/IC |
|---|---|---|
| 存储 | BRAM/LUTRAM 由综合推断 | SRAM 宏单元（memory compiler），显式例化 1R1W/2R |
| 同步器 | 两级触发器 + ASYNC_REG | 库专用同步单元 + dont_touch，MTBF 计算 |
| 约束 | XDC（Vivado） | SDC（Design Compiler / PrimeTime） |
| CDC 检查 | report_cdc | SpyGlass CDC / Questa CDC 结构性检查签核 |
| 流程 | 综合→实现→比特流 | RTL→综合→DFT→P&R→STA→Signoff |
| 时序 | 静态时序分析看 WNS | STA 签核 setup/hold，多 corner（SS/TT/FF） |
| 验证 | TB/ILA | UVM、形式验证、门级后仿 |

先把 FPGA 上的合理 RTL 风格、时序约束、CDC 和验证做扎实，转到 ASIC 时只是工具链和物理库的差异，设计思想是共通的。

**总结一句话**：同步 FIFO 是"存储 + 指针 + 空满判断"的环形缓冲区；异步 FIFO 在此基础上把指针换成格雷码、跨域用两级同步器、用"保守的满/空"换安全。硬件设计的思维不是记代码，而是：**把问题抽象成状态和时序、算清代价、盯住边界条件、用可验证的方式证明它是对的。**

