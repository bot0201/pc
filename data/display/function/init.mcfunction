# 初始化显示屏计分板
scoreboard objectives add display_px dummy
scoreboard objectives add display_color dummy

# 屏幕原点坐标
scoreboard players set #origin_x display_px 60
scoreboard players set #origin_y display_px 70
scoreboard players set #origin_z display_px 150

# 屏幕尺寸
scoreboard players set #width display_px 8
scoreboard players set #height display_px 8

# 颜色编码表（16色，对应混凝土/羊毛）
# 0=黑 1=红 2=绿 3=蓝 4=黄 5=青 6=紫 7=白
# 8=橙 9=粉 10=灰 11=棕 12=浅蓝 13=黄绿 14=品红 15=浅灰

# 清屏（全部设为0=黑色）
function display:clear
