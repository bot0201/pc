# 从ROM读取指令到总线
# 地址由 #bus_addr bus_addr 提供
scoreboard players operation #rom_addr rom_addr = #bus_addr bus_addr
function rom:read
scoreboard players operation #bus_data bus = #rom_data rom_data