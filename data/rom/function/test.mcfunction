# ROM位拆分测试函数
# 测试地址0：数据=10，二进制=0000 0000 0000 1010
# 预期结果：bit1=2, bit3=8，其余为0

scoreboard players set #rom_addr rom_addr 0
function rom:read

# 显示所有位到聊天栏
tellraw @a ["=== ROM测试 地址0 ==="]
tellraw @a ["数据值: ",{"score":{"name":"#rom_data","objective":"rom_data"}}]
tellraw @a ["bit0: ",{"score":{"name":"#bit0","objective":"rom_bit"}}]
tellraw @a ["bit1: ",{"score":{"name":"#bit1","objective":"rom_bit"}}]
tellraw @a ["bit2: ",{"score":{"name":"#bit2","objective":"rom_bit"}}]
tellraw @a ["bit3: ",{"score":{"name":"#bit3","objective":"rom_bit"}}]
tellraw @a ["bit4: ",{"score":{"name":"#bit4","objective":"rom_bit"}}]
tellraw @a ["bit5: ",{"score":{"name":"#bit5","objective":"rom_bit"}}]
tellraw @a ["bit6: ",{"score":{"name":"#bit6","objective":"rom_bit"}}]
tellraw @a ["bit7: ",{"score":{"name":"#bit7","objective":"rom_bit"}}]
tellraw @a ["bit8~15: 省略"]

# 验证正确性
# 地址0=10，预期：bit1=2, bit3=8
tellraw @a ["=== 验证 ==="]
execute if score #bit1 rom_bit matches 2 if score #bit3 rom_bit matches 8 run tellraw @a ["结果: 通过"]
execute unless score #bit1 rom_bit matches 2 run tellraw @a ["结果: 失败 - bit1错误"]
execute unless score #bit3 rom_bit matches 8 run tellraw @a ["结果: 失败 - bit3错误"]

# 测试地址1：数据=295，二进制=0000 0001 0010 0111
# 预期结果：bit0=1, bit1=2, bit2=4, bit5=32, bit8=256
scoreboard players set #rom_addr rom_addr 1
function rom:read

tellraw @a ["=== ROM测试 地址1 ==="]
tellraw @a ["数据值: ",{"score":{"name":"#rom_data","objective":"rom_data"}}]
tellraw @a ["bit0: ",{"score":{"name":"#bit0","objective":"rom_bit"}}]
tellraw @a ["bit1: ",{"score":{"name":"#bit1","objective":"rom_bit"}}]
tellraw @a ["bit2: ",{"score":{"name":"#bit2","objective":"rom_bit"}}]
tellraw @a ["bit3: ",{"score":{"name":"#bit3","objective":"rom_bit"}}]
tellraw @a ["bit4: ",{"score":{"name":"#bit4","objective":"rom_bit"}}]
tellraw @a ["bit5: ",{"score":{"name":"#bit5","objective":"rom_bit"}}]
tellraw @a ["bit6: ",{"score":{"name":"#bit6","objective":"rom_bit"}}]
tellraw @a ["bit7: ",{"score":{"name":"#bit7","objective":"rom_bit"}}]
tellraw @a ["bit8: ",{"score":{"name":"#bit8","objective":"rom_bit"}}]

# 295 = 256 + 32 + 4 + 2 + 1 = bit8 + bit5 + bit2 + bit1 + bit0
execute if score #bit0 rom_bit matches 1 if score #bit1 rom_bit matches 2 if score #bit2 rom_bit matches 4 if score #bit5 rom_bit matches 32 if score #bit8 rom_bit matches 256 run tellraw @a ["结果: 通过"]
execute unless score #bit0 rom_bit matches 1 run tellraw @a ["结果: 失败 - bit0错误"]
execute unless score #bit1 rom_bit matches 2 run tellraw @a ["结果: 失败 - bit1错误"]
execute unless score #bit2 rom_bit matches 4 run tellraw @a ["结果: 失败 - bit2错误"]
execute unless score #bit5 rom_bit matches 32 run tellraw @a ["结果: 失败 - bit5错误"]
execute unless score #bit8 rom_bit matches 256 run tellraw @a ["结果: 失败 - bit8错误"]