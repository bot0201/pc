# data/rom/function/firmware.mcfunction
# 测试固件：验证 LI/ADD/SUB 指令

# 地址0: LI r0, 5  -> 操作码C(12), Rd=0, imm=5 -> 0xC005 = 49157
execute if score #rom_addr rom_addr matches 0 run scoreboard players set #rom_data rom_data 49157

# 地址1: LI r1, 3  -> 操作码C, Rd=1, imm=3 -> 0xC103 = 49411
execute if score #rom_addr rom_addr matches 1 run scoreboard players set #rom_data rom_data 49411

# 地址2: ADD r2, r0, r1 -> 0x2201 = 8705
execute if score #rom_addr rom_addr matches 2 run scoreboard players set #rom_data rom_data 8705

# 地址3: SUB r3, r0, r1 -> 0x3301 = 13057
execute if score #rom_addr rom_addr matches 3 run scoreboard players set #rom_data rom_data 13057

# 地址4: NOP -> 0x0000 = 0
execute if score #rom_addr rom_addr matches 4 run scoreboard players set #rom_data rom_data 0