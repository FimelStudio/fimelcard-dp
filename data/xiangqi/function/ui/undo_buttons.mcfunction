# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["悔棋"]
data modify storage xiangqi:ui phase set value "fimel_card.game.13.xiangqi.ui.undo_buttons.value_002"
# 原中文：["申请悔棋"]
execute if entity @e[tag=xq.current,scores={xq_undo=0},limit=1] run function xiangqi:ui/button {code:6,label:{"translate":"fimel_card.game.13.xiangqi.ui.undo_buttons.label_001","fallback":"申请悔棋"},color:"yellow"}
# 原中文：["悔棋申请已发出，等待对手回应。"]
execute unless entity @e[tag=xq.current,scores={xq_undo=0},limit=1] if score @s xq_side = @e[tag=xq.current,limit=1] xq_undo run data modify storage xiangqi:ui phase set value "fimel_card.game.13.xiangqi.ui.undo_buttons.value_001"
# 原中文：["同意悔棋"]
execute unless entity @e[tag=xq.current,scores={xq_undo=0},limit=1] unless score @s xq_side = @e[tag=xq.current,limit=1] xq_undo run function xiangqi:ui/button {code:7,label:{"translate":"fimel_card.game.13.xiangqi.ui.undo_buttons.label_002","fallback":"同意悔棋"},color:"green"}
# 原中文：["拒绝悔棋"]
execute unless entity @e[tag=xq.current,scores={xq_undo=0},limit=1] unless score @s xq_side = @e[tag=xq.current,limit=1] xq_undo run function xiangqi:ui/button {code:8,label:{"translate":"fimel_card.game.13.xiangqi.ui.undo_buttons.label_003","fallback":"拒绝悔棋"},color:"gray"}
