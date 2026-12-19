# 写入寄存器
# 输入：#reg_addr reg_addr（目标寄存器地址0~15）
#       #reg_in reg_val（要写入的数据）
# 功能：将 #reg_in 写入对应寄存器

execute if score #reg_addr reg_addr matches 0 run scoreboard players operation #r0 reg_val = #reg_in reg_val
execute if score #reg_addr reg_addr matches 1 run scoreboard players operation #r1 reg_val = #reg_in reg_val
execute if score #reg_addr reg_addr matches 2 run scoreboard players operation #r2 reg_val = #reg_in reg_val
execute if score #reg_addr reg_addr matches 3 run scoreboard players operation #r3 reg_val = #reg_in reg_val
execute if score #reg_addr reg_addr matches 4 run scoreboard players operation #r4 reg_val = #reg_in reg_val
execute if score #reg_addr reg_addr matches 5 run scoreboard players operation #r5 reg_val = #reg_in reg_val
execute if score #reg_addr reg_addr matches 6 run scoreboard players operation #r6 reg_val = #reg_in reg_val
execute if score #reg_addr reg_addr matches 7 run scoreboard players operation #r7 reg_val = #reg_in reg_val
execute if score #reg_addr reg_addr matches 8 run scoreboard players operation #r8 reg_val = #reg_in reg_val
execute if score #reg_addr reg_addr matches 9 run scoreboard players operation #r9 reg_val = #reg_in reg_val
execute if score #reg_addr reg_addr matches 10 run scoreboard players operation #r10 reg_val = #reg_in reg_val
execute if score #reg_addr reg_addr matches 11 run scoreboard players operation #r11 reg_val = #reg_in reg_val
execute if score #reg_addr reg_addr matches 12 run scoreboard players operation #r12 reg_val = #reg_in reg_val
execute if score #reg_addr reg_addr matches 13 run scoreboard players operation #r13 reg_val = #reg_in reg_val
execute if score #reg_addr reg_addr matches 14 run scoreboard players operation #r14 reg_val = #reg_in reg_val
execute if score #reg_addr reg_addr matches 15 run scoreboard players operation #r15 reg_val = #reg_in reg_val