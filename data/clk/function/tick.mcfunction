# 时钟主循环，每游戏tick调用
# 如果时钟在运行
execute if score #clk_running clk matches 1 run scoreboard players remove #clk_timer clk 1
execute if score #clk_running clk matches 1 if score #clk_timer clk matches ..0 run function cu:tick
execute if score #clk_running clk matches 1 if score #clk_timer clk matches ..0 run scoreboard players operation #clk_timer clk = #clk_period clk