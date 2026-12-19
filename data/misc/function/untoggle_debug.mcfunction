title @p title {"text":"调试模式关闭失败","color":"red","bold":true}
title @p subtitle {"text":"您似乎已经关闭了调试模式","color":"gray","bold":false}
tag @p remove debug
execute if entity @p[tag=!debug,tag=!nodebug] run tellraw @p [{"text":"[debug]","color":"green"}, {"text":"调试模式已关闭","color":"white"}]
execute if entity @p[tag=!debug,tag=!nodebug] run title @p title {"text":"调试模式已关闭","color":"green","bold":true}
execute if entity @p[tag=!debug,tag=!nodebug] run title @p subtitle {"text":"function的执行日志将不会再打印于聊天框","color":"gray","italic":true}
tag @p add nodebug