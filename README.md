# ZYNQ_learning

myself ZYNQ_learning

个人 ZYNQ / FPGA 学习记录，包含学习问答笔记和 Vivado 实验工程源码。

## 目录

| 路径 | 内容 |
|---|---|
| `ZYNQ学习问答笔记.md` | 学习过程中的问答汇总（Verilog 语法、Vivado 工具链、时钟资源、仿真、时序约束等） |
| `workspace/pll_test/` | PLL IP（Clocking Wizard / MMCM）实验 + testbench |
| `workspace/project_vivado_test1/` | LED 流水灯工程（含 ILA 调试） |
| `workspace/RAM_test/` | Block RAM IP 读写实验 |
| `workspace/project_test1/` | 早期练习工程 |

## 说明

- `*.runs/`、`*.cache/`、`*.gen/`、`*.ip_user_files/` 等 Vivado 生成物已通过 `.gitignore` 忽略
- `.xpr` 工程文件未入库，可用 Vivado 新建工程后引用对应 `.srcs` 下的源码、约束和 `.xci`

## 环境

- Vivado 2024.1
- 目标器件：xc7z020clg400-2（Zynq-7020）
