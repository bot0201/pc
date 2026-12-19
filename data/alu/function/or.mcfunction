# 逻辑或（简化版）
scoreboard players set #alu_result alu_result 0
execute if score #alu_a alu_a matches 1.. run scoreboard players set #alu_result alu_result 1
execute if score #alu_a alu_a matches ..-1 run scoreboard players set #alu_result alu_result 1
execute if score #alu_b alu_b matches 1.. run scoreboard players set #alu_result alu_result 1
execute if score #alu_b alu_b matches ..-1 run scoreboard players set #alu_result alu_result 1

scoreboard players set #alu_zero alu_zero 0
execute if score #alu_result alu_result matches 0 run scoreboard players set #alu_zero alu_zero 1