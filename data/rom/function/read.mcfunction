# 清空旧数据
scoreboard players reset * rom_data
scoreboard players reset * rom_bit
# 调用固件查表
function rom:firmware
# 复制数据到临时变量用于逐位拆分
scoreboard players operation #tmp rom_data = #rom_data rom_data
# bit0: 判断奇偶（最低位）
scoreboard players set #bit0 rom_bit 0
execute if score #tmp rom_data matches 1.. run scoreboard players operation #bit0 rom_bit = #bit0 rom_tmp
# bit1: 除以2，再判断奇偶
scoreboard players operation #tmp rom_data /= #c2 rom_tmp
scoreboard players set #bit1 rom_bit 0
execute if score #tmp rom_data matches 1.. run scoreboard players operation #bit1 rom_bit = #bit1 rom_tmp
# bit2
scoreboard players operation #tmp rom_data /= #c2 rom_tmp
scoreboard players set #bit2 rom_bit 0
execute if score #tmp rom_data matches 1.. run scoreboard players operation #bit2 rom_bit = #bit2 rom_tmp
# bit3
scoreboard players operation #tmp rom_data /= #c2 rom_tmp
scoreboard players set #bit3 rom_bit 0
execute if score #tmp rom_data matches 1.. run scoreboard players operation #bit3 rom_bit = #bit3 rom_tmp
# bit4
scoreboard players operation #tmp rom_data /= #c2 rom_tmp
scoreboard players set #bit4 rom_bit 0
execute if score #tmp rom_data matches 1.. run scoreboard players operation #bit4 rom_bit = #bit4 rom_tmp
# bit5
scoreboard players operation #tmp rom_data /= #c2 rom_tmp
scoreboard players set #bit5 rom_bit 0
execute if score #tmp rom_data matches 1.. run scoreboard players operation #bit5 rom_bit = #bit5 rom_tmp
# bit6
scoreboard players operation #tmp rom_data /= #c2 rom_tmp
scoreboard players set #bit6 rom_bit 0
execute if score #tmp rom_data matches 1.. run scoreboard players operation #bit6 rom_bit = #bit6 rom_tmp
# bit7
scoreboard players operation #tmp rom_data /= #c2 rom_tmp
scoreboard players set #bit7 rom_bit 0
execute if score #tmp rom_data matches 1.. run scoreboard players operation #bit7 rom_bit = #bit7 rom_tmp
# bit8
scoreboard players operation #tmp rom_data /= #c2 rom_tmp
scoreboard players set #bit8 rom_bit 0
execute if score #tmp rom_data matches 1.. run scoreboard players operation #bit8 rom_bit = #bit8 rom_tmp
# bit9
scoreboard players operation #tmp rom_data /= #c2 rom_tmp
scoreboard players set #bit9 rom_bit 0
execute if score #tmp rom_data matches 1.. run scoreboard players operation #bit9 rom_bit = #bit9 rom_tmp
# bit10
scoreboard players operation #tmp rom_data /= #c2 rom_tmp
scoreboard players set #bit10 rom_bit 0
execute if score #tmp rom_data matches 1.. run scoreboard players operation #bit10 rom_bit = #bit10 rom_tmp
# bit11
scoreboard players operation #tmp rom_data /= #c2 rom_tmp
scoreboard players set #bit11 rom_bit 0
execute if score #tmp rom_data matches 1.. run scoreboard players operation #bit11 rom_bit = #bit11 rom_tmp
# bit12
scoreboard players operation #tmp rom_data /= #c2 rom_tmp
scoreboard players set #bit12 rom_bit 0
execute if score #tmp rom_data matches 1.. run scoreboard players operation #bit12 rom_bit = #bit12 rom_tmp
# bit13
scoreboard players operation #tmp rom_data /= #c2 rom_tmp
scoreboard players set #bit13 rom_bit 0
execute if score #tmp rom_data matches 1.. run scoreboard players operation #bit13 rom_bit = #bit13 rom_tmp
# bit14
scoreboard players operation #tmp rom_data /= #c2 rom_tmp
scoreboard players set #bit14 rom_bit 0
execute if score #tmp rom_data matches 1.. run scoreboard players operation #bit14 rom_bit = #bit14 rom_tmp
# bit15
scoreboard players operation #tmp rom_data /= #c2 rom_tmp
scoreboard players set #bit15 rom_bit 0
execute if score #tmp rom_data matches 1.. run scoreboard players operation #bit15 rom_bit = #bit15 rom_tmp