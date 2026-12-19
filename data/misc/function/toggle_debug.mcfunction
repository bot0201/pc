title @p title {"text":"调试模式开启失败","color":"red","bold":true}
tag @p add debug
tag @p remove nodebug
execute if entity @p[tag=debug] run tellraw @p [{"text":"[debug]","color":"green"}, {"text":"调试模式已开启","color":"white"}]
execute if entity @p[tag=debug] run title @p title {"text":"调试模式已开启","color":"green","bold":true}
execute if entity @p[tag=debug] run title @p subtitle {"text":"function的执行日志将打印于聊天框,其他人无法看到","color":"gray","italic":true}
