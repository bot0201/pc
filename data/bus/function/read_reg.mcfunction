# 从寄存器读取数据到总线
# 地址由 #bus_addr bus_addr 提供（寄存器号）
scoreboard players operation #reg_addr reg_addr = #bus_addr bus_addr
function reg:read
scoreboard players operation #bus_data bus = #reg_out reg_val