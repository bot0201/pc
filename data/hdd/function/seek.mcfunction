# 寻道：将读写头移动到指定地址
# 输入：#target_addr hdd_addr
# 输出：更新 #head_addr

scoreboard players operation #head_addr hdd_addr = #target_addr hdd_addr

# 计算坐标
# x = origin_x + (addr % 16)
# z = origin_z + (addr / 16)

# 复制到临时变量
scoreboard players operation #tmp_x hdd_addr = #target_addr hdd_addr
scoreboard players operation #tmp_z hdd_addr = #target_addr hdd_addr

# x = addr % 16（取低4位）
scoreboard players operation #tmp_x hdd_addr %= #hdd_size hdd_addr

# z = addr / 16（右移4位）
scoreboard players operation #tmp_z hdd_addr /= #hdd_size hdd_addr

# 加上原点
scoreboard players operation #head_x hdd_addr = #hdd_origin_x hdd_addr
scoreboard players operation #head_x hdd_addr += #tmp_x hdd_addr

scoreboard players operation #head_z hdd_addr = #hdd_origin_z hdd_addr
scoreboard players operation #head_z hdd_addr += #tmp_z hdd_addr

# y 固定
scoreboard players operation #head_y hdd_addr = #hdd_origin_y hdd_addr

# 调试输出
execute if entity @a[tag=debug] run tellraw @a[tag=debug] [{"text":"[HDD] 寻道到地址 ","color":"green"},{"score":{"name":"#head_addr","objective":"hdd_addr"}},{"text":" 坐标("},{"score":{"name":"#head_x","objective":"hdd_addr"}},{"text":", "},{"score":{"name":"#head_y","objective":"hdd_addr"}},{"text":", "},{"score":{"name":"#head_z","objective":"hdd_addr"}},{"text":")"}]