# 初始化寄存器系统
scoreboard objectives add reg_addr dummy
scoreboard objectives add reg_val dummy

# 16个通用寄存器 #r0 ~ #r15
scoreboard players set #r0 reg_val 0
scoreboard players set #r1 reg_val 0
scoreboard players set #r2 reg_val 0
scoreboard players set #r3 reg_val 0
scoreboard players set #r4 reg_val 0
scoreboard players set #r5 reg_val 0
scoreboard players set #r6 reg_val 0
scoreboard players set #r7 reg_val 0
scoreboard players set #r8 reg_val 0
scoreboard players set #r9 reg_val 0
scoreboard players set #r10 reg_val 0
scoreboard players set #r11 reg_val 0
scoreboard players set #r12 reg_val 0
scoreboard players set #r13 reg_val 0
scoreboard players set #r14 reg_val 0
scoreboard players set #r15 reg_val 0

# 总线变量
scoreboard players set #reg_in reg_val 0
scoreboard players set #reg_out reg_val 0
scoreboard players set #reg_addr reg_addr 0