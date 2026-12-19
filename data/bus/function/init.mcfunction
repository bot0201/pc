# 初始化总线命名空间计分板
scoreboard objectives add bus dummy
scoreboard objectives add bus_addr dummy
scoreboard objectives add bus_ctrl dummy

# 初始化总线
scoreboard players set #bus_data bus 0
scoreboard players set #bus_addr bus_addr 0
scoreboard players set #bus_ctrl bus_ctrl 0