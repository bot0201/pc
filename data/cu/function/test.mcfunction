# CU 测试：运行5条指令（15个状态周期）
function cu:init
function reg:init
function alu:init
function rom:init

tellraw @a [{"text":"[CU测试] 开始执行...","color":"yellow"}]

# 5条指令 * 3状态 = 15次tick
function cu:tick
function cu:tick
function cu:tick
function cu:tick
function cu:tick
function cu:tick
function cu:tick
function cu:tick
function cu:tick
function cu:tick
function cu:tick
function cu:tick
function cu:tick
function cu:tick
function cu:tick

# 检查结果
scoreboard players set #reg_addr reg_addr 0
function reg:read
tellraw @a [{"text":"[CU测试] r0 应为5: "},{"score":{"name":"#reg_out","objective":"reg_val"}}]

scoreboard players set #reg_addr reg_addr 1
function reg:read
tellraw @a [{"text":"[CU测试] r1 应为3: "},{"score":{"name":"#reg_out","objective":"reg_val"}}]

scoreboard players set #reg_addr reg_addr 2
function reg:read
tellraw @a [{"text":"[CU测试] r2 应为8: "},{"score":{"name":"#reg_out","objective":"reg_val"}}]

scoreboard players set #reg_addr reg_addr 3
function reg:read
tellraw @a [{"text":"[CU测试] r3 应为2: "},{"score":{"name":"#reg_out","objective":"reg_val"}}]

tellraw @a [{"text":"[CU测试] 完成！","color":"green"}]