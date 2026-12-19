# data/cu/function/fetch.mcfunction
# PC -> ROM地址，读取指令
scoreboard players operation #rom_addr rom_addr = #pc pc
function rom:read
# PC + 1
function pc:inc
# 进入decode状态
scoreboard players set #cu_state cu_state 1