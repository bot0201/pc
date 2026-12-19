# 寄存器测试
function reg:init

# 测试1：r0 = 100
scoreboard players set #reg_addr reg_addr 0
scoreboard players set #reg_in reg_val 100
function reg:write

# 测试2：r5 = 255
scoreboard players set #reg_addr reg_addr 5
scoreboard players set #reg_in reg_val 255
function reg:write

# 测试3：r15 = 42
scoreboard players set #reg_addr reg_addr 15
scoreboard players set #reg_in reg_val 42
function reg:write

# 读取验证 r0
scoreboard players set #reg_addr reg_addr 0
function reg:read
tellraw @a [{"text":"[REG测试] r0 写入:100 读取:"},{"score":{"name":"#reg_out","objective":"reg_val"}}]

# 读取验证 r5
scoreboard players set #reg_addr reg_addr 5
function reg:read
tellraw @a [{"text":"[REG测试] r5 写入:255 读取:"},{"score":{"name":"#reg_out","objective":"reg_val"}}]

# 读取验证 r15
scoreboard players set #reg_addr reg_addr 15
function reg:read
tellraw @a [{"text":"[REG测试] r15 写入:42 读取:"},{"score":{"name":"#reg_out","objective":"reg_val"}}]

# 验证未写入的 r1 仍为0
scoreboard players set #reg_addr reg_addr 1
function reg:read
tellraw @a [{"text":"[REG测试] r1 应为0 读取:"},{"score":{"name":"#reg_out","objective":"reg_val"}}]

tellraw @a [{"text":"[REG测试] 完成！","color":"green"}]