# 从 rom_data 加载指令到 IR 并拆分字段
scoreboard players operation #ir ir = #rom_data rom_data

# 操作码 = ir >> 12
scoreboard players operation #ir_op ir_op = #ir ir
scoreboard players operation #ir_op ir_op /= #c4096 ir

# Rd = (ir >> 8) & 0xF
scoreboard players operation #ir_rd ir_rd = #ir ir
scoreboard players operation #ir_rd ir_rd /= #c256 ir
scoreboard players operation #ir_rd ir_rd %= #c16 ir

# Ra = (ir >> 4) & 0xF
scoreboard players operation #ir_ra ir_ra = #ir ir
scoreboard players operation #ir_ra ir_ra /= #c16 ir
scoreboard players operation #ir_ra ir_ra %= #c16 ir

# Rb/Imm = ir & 0xF
scoreboard players operation #ir_rb ir_rb = #ir ir
scoreboard players operation #ir_rb ir_rb %= #c16 ir

# 立即数
scoreboard players operation #ir_imm ir_imm = #ir_rb ir_rb