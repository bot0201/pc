# 根据操作码执行

# NOP (0x0)
execute if score #ir_op ir_op matches 0 run scoreboard players set #cu_state cu_state 0

# MOV (0x1): Rd = Ra
execute if score #ir_op ir_op matches 1 run scoreboard players operation #reg_addr reg_addr = #ir_ra ir_ra
execute if score #ir_op ir_op matches 1 run function reg:read
execute if score #ir_op ir_op matches 1 run scoreboard players operation #reg_in reg_val = #reg_out reg_val
execute if score #ir_op ir_op matches 1 run scoreboard players operation #reg_addr reg_addr = #ir_rd ir_rd
execute if score #ir_op ir_op matches 1 run function reg:write
execute if score #ir_op ir_op matches 1 run scoreboard players set #cu_state cu_state 0

# ADD (0x2): Rd = Ra + Rb
execute if score #ir_op ir_op matches 2 run scoreboard players operation #reg_addr reg_addr = #ir_ra ir_ra
execute if score #ir_op ir_op matches 2 run function reg:read
execute if score #ir_op ir_op matches 2 run scoreboard players operation #alu_a alu_a = #reg_out reg_val
execute if score #ir_op ir_op matches 2 run scoreboard players operation #reg_addr reg_addr = #ir_rb ir_rb
execute if score #ir_op ir_op matches 2 run function reg:read
execute if score #ir_op ir_op matches 2 run scoreboard players operation #alu_b alu_b = #reg_out reg_val
execute if score #ir_op ir_op matches 2 run function alu:add
execute if score #ir_op ir_op matches 2 run scoreboard players operation #reg_in reg_val = #alu_result alu_result
execute if score #ir_op ir_op matches 2 run scoreboard players operation #reg_addr reg_addr = #ir_rd ir_rd
execute if score #ir_op ir_op matches 2 run function reg:write
execute if score #ir_op ir_op matches 2 run scoreboard players set #cu_state cu_state 0

# SUB (0x3): Rd = Ra - Rb
execute if score #ir_op ir_op matches 3 run scoreboard players operation #reg_addr reg_addr = #ir_ra ir_ra
execute if score #ir_op ir_op matches 3 run function reg:read
execute if score #ir_op ir_op matches 3 run scoreboard players operation #alu_a alu_a = #reg_out reg_val
execute if score #ir_op ir_op matches 3 run scoreboard players operation #reg_addr reg_addr = #ir_rb ir_rb
execute if score #ir_op ir_op matches 3 run function reg:read
execute if score #ir_op ir_op matches 3 run scoreboard players operation #alu_b alu_b = #reg_out reg_val
execute if score #ir_op ir_op matches 3 run function alu:sub
execute if score #ir_op ir_op matches 3 run scoreboard players operation #reg_in reg_val = #alu_result alu_result
execute if score #ir_op ir_op matches 3 run scoreboard players operation #reg_addr reg_addr = #ir_rd ir_rd
execute if score #ir_op ir_op matches 3 run function reg:write
execute if score #ir_op ir_op matches 3 run scoreboard players set #cu_state cu_state 0

# JMP (0x6): PC = addr
execute if score #ir_op ir_op matches 6 run scoreboard players operation #pc_target pc = #ir_ra ir_ra
execute if score #ir_op ir_op matches 6 run function pc:jump
execute if score #ir_op ir_op matches 6 run scoreboard players set #cu_state cu_state 0

# JZ (0x7): if zero, PC = addr
execute if score #ir_op ir_op matches 7 run scoreboard players operation #pc_target pc = #ir_ra ir_ra
execute if score #ir_op ir_op matches 7 run function pc:cjump
execute if score #ir_op ir_op matches 7 run scoreboard players set #cu_state cu_state 0

# AND (0x8): Rd = Ra & Rb
execute if score #ir_op ir_op matches 8 run scoreboard players operation #reg_addr reg_addr = #ir_ra ir_ra
execute if score #ir_op ir_op matches 8 run function reg:read
execute if score #ir_op ir_op matches 8 run scoreboard players operation #alu_a alu_a = #reg_out reg_val
execute if score #ir_op ir_op matches 8 run scoreboard players operation #reg_addr reg_addr = #ir_rb ir_rb
execute if score #ir_op ir_op matches 8 run function reg:read
execute if score #ir_op ir_op matches 8 run scoreboard players operation #alu_b alu_b = #reg_out reg_val
execute if score #ir_op ir_op matches 8 run function alu:and
execute if score #ir_op ir_op matches 8 run scoreboard players operation #reg_in reg_val = #alu_result alu_result
execute if score #ir_op ir_op matches 8 run scoreboard players operation #reg_addr reg_addr = #ir_rd ir_rd
execute if score #ir_op ir_op matches 8 run function reg:write
execute if score #ir_op ir_op matches 8 run scoreboard players set #cu_state cu_state 0

# OR (0x9): Rd = Ra | Rb
execute if score #ir_op ir_op matches 9 run scoreboard players operation #reg_addr reg_addr = #ir_ra ir_ra
execute if score #ir_op ir_op matches 9 run function reg:read
execute if score #ir_op ir_op matches 9 run scoreboard players operation #alu_a alu_a = #reg_out reg_val
execute if score #ir_op ir_op matches 9 run scoreboard players operation #reg_addr reg_addr = #ir_rb ir_rb
execute if score #ir_op ir_op matches 9 run function reg:read
execute if score #ir_op ir_op matches 9 run scoreboard players operation #alu_b alu_b = #reg_out reg_val
execute if score #ir_op ir_op matches 9 run function alu:or
execute if score #ir_op ir_op matches 9 run scoreboard players operation #reg_in reg_val = #alu_result alu_result
execute if score #ir_op ir_op matches 9 run scoreboard players operation #reg_addr reg_addr = #ir_rd ir_rd
execute if score #ir_op ir_op matches 9 run function reg:write
execute if score #ir_op ir_op matches 9 run scoreboard players set #cu_state cu_state 0

# NOT (0xA=10): Rd = ~Ra
execute if score #ir_op ir_op matches 10 run scoreboard players operation #reg_addr reg_addr = #ir_ra ir_ra
execute if score #ir_op ir_op matches 10 run function reg:read
execute if score #ir_op ir_op matches 10 run scoreboard players operation #alu_a alu_a = #reg_out reg_val
execute if score #ir_op ir_op matches 10 run function alu:not
execute if score #ir_op ir_op matches 10 run scoreboard players operation #reg_in reg_val = #alu_result alu_result
execute if score #ir_op ir_op matches 10 run scoreboard players operation #reg_addr reg_addr = #ir_rd ir_rd
execute if score #ir_op ir_op matches 10 run function reg:write
execute if score #ir_op ir_op matches 10 run scoreboard players set #cu_state cu_state 0

# LI (0xC=12): Rd = imm
execute if score #ir_op ir_op matches 12 run scoreboard players operation #reg_in reg_val = #ir_imm ir_imm
execute if score #ir_op ir_op matches 12 run scoreboard players operation #reg_addr reg_addr = #ir_rd ir_rd
execute if score #ir_op ir_op matches 12 run function reg:write
execute if score #ir_op ir_op matches 12 run scoreboard players set #cu_state cu_state 0

# 未实现指令当作NOP，防止卡死
execute if score #ir_op ir_op matches 4..5 run scoreboard players set #cu_state cu_state 0
execute if score #ir_op ir_op matches 11 run scoreboard players set #cu_state cu_state 0
execute if score #ir_op ir_op matches 13..15 run scoreboard players set #cu_state cu_state 0