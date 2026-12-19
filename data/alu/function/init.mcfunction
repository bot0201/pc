# 纯计分板 ALU 初始化
# 新建纯计分板ALU
scoreboard objectives add alu_a dummy
scoreboard objectives add alu_b dummy
scoreboard objectives add alu_result dummy
scoreboard objectives add alu_zero dummy
scoreboard objectives add alu_carry dummy

# 初始化变量
scoreboard players set #alu_a alu_a 0
scoreboard players set #alu_b alu_b 0
scoreboard players set #alu_result alu_result 0
scoreboard players set #alu_zero alu_zero 0
scoreboard players set #alu_carry alu_carry 0

# 保留const用于BCD显示等
scoreboard objectives add const dummy
scoreboard players set c1 const 1
scoreboard players set c2 const 2
scoreboard players set c4 const 4
scoreboard players set c8 const 8
scoreboard players set c16 const 16
scoreboard players set c10 const 10
scoreboard players set c100 const 100
scoreboard players set c1000 const 1000
scoreboard players set c10000 const 10000