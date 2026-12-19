# 初始化CU命名空间计分板
scoreboard objectives add cu_state dummy

# 初始化状态
scoreboard players set #cu_state cu_state 0

# 调用PC和IR初始化
function pc:init
function ir:init