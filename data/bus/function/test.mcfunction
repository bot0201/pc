# 总线测试
function bus:init
function reg:init
function rom:init
function hdd:init

tellraw @a [{"text":"[总线测试] 开始...","color":"yellow"}]

# 测试1: 写寄存器 r5 = 123
scoreboard players set #bus_data bus 123
scoreboard players set #bus_addr bus_addr 5
function bus:write_reg

# 读回寄存器 r5
scoreboard players set #bus_addr bus_addr 5
function bus:read_reg
tellraw @a [{"text":"[总线测试] 寄存器 r5 应为123: "},{"score":{"name":"#bus_data","objective":"bus"}}]

# 测试2: 读ROM地址0（应该是LI r0,5 = 49157）
scoreboard players set #bus_addr bus_addr 0
function bus:read_rom
tellraw @a [{"text":"[总线测试] ROM[0] 应为49157: "},{"score":{"name":"#bus_data","objective":"bus"}}]

# 测试3: ALU结果（先做一次加法）
scoreboard players set #alu_a alu_a 10
scoreboard players set #alu_b alu_b 20
function alu:add
function bus:read_alu
tellraw @a [{"text":"[总线测试] ALU结果 应为30: "},{"score":{"name":"#bus_data","objective":"bus"}}]

tellraw @a [{"text":"[总线测试] 完成！","color":"green"}]