@echo off
for /L %%i in (256,1,511) do (
    echo scoreboard players set #hdd%%i hdd_data 0 >> data/hdd/function/init.mcfunction
    echo execute if score #hdd_addr hdd_addr matches %%i run scoreboard players operation #hdd_data hdd_data = #hdd%%i hdd_data >> data/hdd/function/read.mcfunction
    echo execute if score #hdd_addr hdd_addr matches %%i run scoreboard players operation #hdd%%i hdd_data = #hdd_data hdd_data >> data/hdd/function/write.mcfunction
    echo scoreboard players set #ram%%i ram_data 0 >> data/ram/function/init.mcfunction
    echo execute if score #ram_addr ram_addr matches %%i run scoreboard players operation #ram_data ram_data = #ram%%i ram_data >> data/ram/function/read.mcfunction
    echo execute if score #ram_addr ram_addr matches %%i run scoreboard players operation #ram%%i ram_data = #ram_data ram_data >> data/ram/function/write.mcfunction
)

echo 完成！已扩容到512地址。
pause