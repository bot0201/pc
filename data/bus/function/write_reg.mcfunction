# 将总线数据写入寄存器
# 地址由 #bus_addr bus_addr 提供（寄存器号）
scoreboard players operation #reg_in reg_val = #bus_data bus
scoreboard players operation #reg_addr reg_addr = #bus_addr bus_addr
function reg:write