# 启动时钟
scoreboard players set #clk_running clk 1
scoreboard players operation #clk_timer clk = #clk_period clk
tellraw @a [{"text":"[时钟] 启动，周期=","color":"green"},{"score":{"name":"#clk_period","objective":"clk"}}]