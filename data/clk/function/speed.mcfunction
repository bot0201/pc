# 根据 #clk_speed 设置周期
# 1=慢速(10tick), 2=中速(5tick), 3=快速(2tick)
execute if score #clk_speed clk matches 1 run scoreboard players set #clk_period clk 10
execute if score #clk_speed clk matches 2 run scoreboard players set #clk_period clk 5
execute if score #clk_speed clk matches 3 run scoreboard players set #clk_period clk 2