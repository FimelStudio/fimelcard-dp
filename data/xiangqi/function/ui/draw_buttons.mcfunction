# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["和棋"]
data modify storage xiangqi:ui phase set value "fimel_card.game.13.xiangqi.ui.draw_buttons.value_002"
# 原中文：["提出和棋"]
execute if entity @e[tag=xq.current,scores={xq_draw=0},limit=1] run function xiangqi:ui/button {code:2,label:{"translate":"fimel_card.game.13.xiangqi.ui.draw_buttons.label_001","fallback":"提出和棋"},color:"yellow"}
# 原中文：["和棋申请已发出，等待对手回应。"]
execute unless entity @e[tag=xq.current,scores={xq_draw=0},limit=1] if score @s xq_side = @e[tag=xq.current,limit=1] xq_draw run data modify storage xiangqi:ui phase set value "fimel_card.game.13.xiangqi.ui.draw_buttons.value_001"
# 原中文：["同意和棋"]
execute unless entity @e[tag=xq.current,scores={xq_draw=0},limit=1] unless score @s xq_side = @e[tag=xq.current,limit=1] xq_draw run function xiangqi:ui/button {code:3,label:{"translate":"fimel_card.game.13.xiangqi.ui.draw_buttons.label_002","fallback":"同意和棋"},color:"green"}
# 原中文：["拒绝和棋"]
execute unless entity @e[tag=xq.current,scores={xq_draw=0},limit=1] unless score @s xq_side = @e[tag=xq.current,limit=1] xq_draw run function xiangqi:ui/button {code:4,label:{"translate":"fimel_card.game.13.xiangqi.ui.draw_buttons.label_003","fallback":"拒绝和棋"},color:"gray"}
