# 时钟测试：运行一个完整程序
function clk:init
function cu:init
function reg:init
function alu:init
function rom:init

tellraw @a [{"text":"[时钟测试] 启动时钟运行程序...","color":"yellow"}]

# 设置中速
scoreboard players set #clk_speed clk 2
function clk:speed

# 启动时钟（程序会自动运行）
function clk:start

# 等待一段时间后停止并检查结果
# 由于tick.json会自动驱动，我们手动tick 20次模拟
function clk:tick
function clk:tick
function clk:tick
function clk:tick
function clk:tick
function clk:tick
function clk:tick
function clk:tick
function clk:tick
function clk:tick
function clk:tick
function clk:tick
function clk:tick
function clk:tick
function clk:tick
function clk:tick
function clk:tick
function clk:tick
function clk:tick
function clk:tick

function clk:stop

# 检查结果
scoreboard players set #reg_addr reg_addr 0
function reg:read
tellraw @a [{"text":"[时钟测试] r0 应为5: "},{"score":{"name":"#reg_out","objective":"reg_val"}}]

scoreboard players set #reg_addr reg_addr 1
function reg:read
tellraw @a [{"text":"[时钟测试] r1 应为3: "},{"score":{"name":"#reg_out","objective":"reg_val"}}]

scoreboard players set #reg_addr reg_addr 2
function reg:read
tellraw @a [{"text":"[时钟测试] r2 应为8: "},{"score":{"name":"#reg_out","objective":"reg_val"}}]

scoreboard players set #reg_addr reg_addr 3
function reg:read
tellraw @a [{"text":"[时钟测试] r3 应为2: "},{"score":{"name":"#reg_out","objective":"reg_val"}}]

tellraw @a [{"text":"[时钟测试] 完成！","color":"green"}]