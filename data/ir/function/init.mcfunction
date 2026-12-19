# 初始化 IR 命名空间计分板
scoreboard objectives add ir dummy
scoreboard objectives add ir_op dummy
scoreboard objectives add ir_rd dummy
scoreboard objectives add ir_ra dummy
scoreboard objectives add ir_rb dummy
scoreboard objectives add ir_imm dummy

# 初始化
scoreboard players set #ir ir 0
scoreboard players set #ir_op ir_op 0
scoreboard players set #ir_rd ir_rd 0
scoreboard players set #ir_ra ir_ra 0
scoreboard players set #ir_rb ir_rb 0
scoreboard players set #ir_imm ir_imm 0

# 解码常量（用 ir 目标避免冲突）
scoreboard players set #c4096 ir 4096
scoreboard players set #c256 ir 256
scoreboard players set #c16 ir 16