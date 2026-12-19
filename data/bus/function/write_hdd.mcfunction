# 将总线数据写入HDD
# 地址由 #bus_addr bus_addr 提供
scoreboard players operation #hdd_data hdd_data = #bus_data bus
scoreboard players operation #hdd_addr hdd_addr = #bus_addr bus_addr
function hdd:write