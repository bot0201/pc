function hdd:init
scoreboard players set #hdd_addr hdd_addr 10
scoreboard players set #hdd_data hdd_data 99
function hdd:write
scoreboard players set #hdd_data hdd_data 0
function hdd:read
tellraw @a [{"text":"HDD[10]="},{"score":{"name":"#hdd_data","objective":"hdd_data"}}]