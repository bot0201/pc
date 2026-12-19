# 初始化时钟命名空间计分板
scoreboard objectives add clk dummy

# 时钟状态
scoreboard players set #clk_running clk 0
scoreboard players set #clk_timer clk 0
scoreboard players set #clk_period clk 5
scoreboard players set #clk_speed clk 2