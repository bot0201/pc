# data/cu/function/tick.mcfunction
execute if score #cu_state cu_state matches 0 run function cu:fetch
execute if score #cu_state cu_state matches 1 run function cu:decode
execute if score #cu_state cu_state matches 2 run function cu:execute