# ============ 时序约束 ============
create_clock -period 20 [get_ports clk]

# ============ 引脚约束 ============
set_property PACKAGE_PIN U18 [get_ports {clk}]
set_property IOSTANDARD LVCMOS33 [get_ports {clk}]
set_property PACKAGE_PIN N15 [get_ports {rst_n}]
set_property IOSTANDARD LVCMOS33 [get_ports {rst_n}]

# LED 引脚（与前面实验一致的 4 个 LED）
set_property PACKAGE_PIN M14 [get_ports {dout_o[0]}]
set_property PACKAGE_PIN M15 [get_ports {dout_o[1]}]
set_property PACKAGE_PIN K16 [get_ports {dout_o[2]}]
set_property PACKAGE_PIN J16 [get_ports {dout_o[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {dout_o[*]}]
