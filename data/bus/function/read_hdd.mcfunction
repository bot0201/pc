# 从HDD读取数据到总线
# 地址由 #bus_addr bus_addr 提供
scoreboard players operation #hdd_addr hdd_addr = #bus_addr bus_addr
function hdd:read
scoreboard players operation #bus_data bus = #hdd_data hdd_data