# 纯计分板加法
# 输入：#alu_a alu_a, #alu_b alu_b
# 输出：#alu_result alu_result, #alu_carry alu_carry

scoreboard players operation #alu_result alu_result = #alu_a alu_a
scoreboard players operation #alu_result alu_result += #alu_b alu_b

# 检测溢出
scoreboard players set #alu_carry alu_carry 0
execute if score #alu_result alu_result matches 65536.. run scoreboard players set #alu_carry alu_carry 1

# zero标志
scoreboard players set #alu_zero alu_zero 0
execute if score #alu_result alu_result matches 0 run scoreboard players set #alu_zero alu_zero 1