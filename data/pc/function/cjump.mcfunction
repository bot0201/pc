# 条件跳转：if zero flag, PC = 目标地址
execute if score #alu_zero alu_zero matches 1 run scoreboard players operation #pc pc = #pc_target pc