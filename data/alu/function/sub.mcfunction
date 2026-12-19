# 纯计分板减法
scoreboard players operation #alu_result alu_result = #alu_a alu_a
scoreboard players operation #alu_result alu_result -= #alu_b alu_b

scoreboard players set #alu_zero alu_zero 0
execute if score #alu_result alu_result matches 0 run scoreboard players set #alu_zero alu_zero 1