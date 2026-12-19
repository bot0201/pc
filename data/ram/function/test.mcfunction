function ram:init
scoreboard players set #ram_addr ram_addr 10
scoreboard players set #ram_data ram_data 42
function ram:write
scoreboard players set #ram_data ram_data 0
function ram:read
tellraw @a [{"text":"RAM[10]="},{"score":{"name":"#ram_data","objective":"ram_data"}}]