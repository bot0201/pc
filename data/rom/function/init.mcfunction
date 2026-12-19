# 初始化ROM命名空间计分板
scoreboard objectives add rom_addr dummy
scoreboard objectives add rom_data dummy
scoreboard objectives add rom_bit dummy
# 创建临时计分板用于位拆分
scoreboard objectives add rom_tmp dummy
# 初始化常量计分板（存储位掩码）
scoreboard players set #bit0 rom_tmp 1
scoreboard players set #bit1 rom_tmp 2
scoreboard players set #bit2 rom_tmp 4
scoreboard players set #bit3 rom_tmp 8
scoreboard players set #bit4 rom_tmp 16
scoreboard players set #bit5 rom_tmp 32
scoreboard players set #bit6 rom_tmp 64
scoreboard players set #bit7 rom_tmp 128
scoreboard players set #bit8 rom_tmp 256
scoreboard players set #bit9 rom_tmp 512
scoreboard players set #bit10 rom_tmp 1024
scoreboard players set #bit11 rom_tmp 2048
scoreboard players set #bit12 rom_tmp 4096
scoreboard players set #bit13 rom_tmp 8192
scoreboard players set #bit14 rom_tmp 16384
scoreboard players set #bit15 rom_tmp 32768
# 除法常量用于位拆分
scoreboard players set #c2 rom_tmp 2