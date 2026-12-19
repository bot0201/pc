# 读取寄存器
# 输入：#reg_addr reg_addr（目标寄存器地址0~15）
# 输出：#reg_out reg_val（读取到的数据）

execute if score #reg_addr reg_addr matches 0 run scoreboard players operation #reg_out reg_val = #r0 reg_val
execute if score #reg_addr reg_addr matches 1 run scoreboard players operation #reg_out reg_val = #r1 reg_val
execute if score #reg_addr reg_addr matches 2 run scoreboard players operation #reg_out reg_val = #r2 reg_val
execute if score #reg_addr reg_addr matches 3 run scoreboard players operation #reg_out reg_val = #r3 reg_val
execute if score #reg_addr reg_addr matches 4 run scoreboard players operation #reg_out reg_val = #r4 reg_val
execute if score #reg_addr reg_addr matches 5 run scoreboard players operation #reg_out reg_val = #r5 reg_val
execute if score #reg_addr reg_addr matches 6 run scoreboard players operation #reg_out reg_val = #r6 reg_val
execute if score #reg_addr reg_addr matches 7 run scoreboard players operation #reg_out reg_val = #r7 reg_val
execute if score #reg_addr reg_addr matches 8 run scoreboard players operation #reg_out reg_val = #r8 reg_val
execute if score #reg_addr reg_addr matches 9 run scoreboard players operation #reg_out reg_val = #r9 reg_val
execute if score #reg_addr reg_addr matches 10 run scoreboard players operation #reg_out reg_val = #r10 reg_val
execute if score #reg_addr reg_addr matches 11 run scoreboard players operation #reg_out reg_val = #r11 reg_val
execute if score #reg_addr reg_addr matches 12 run scoreboard players operation #reg_out reg_val = #r12 reg_val
execute if score #reg_addr reg_addr matches 13 run scoreboard players operation #reg_out reg_val = #r13 reg_val
execute if score #reg_addr reg_addr matches 14 run scoreboard players operation #reg_out reg_val = #r14 reg_val
execute if score #reg_addr reg_addr matches 15 run scoreboard players operation #reg_out reg_val = #r15 reg_val