# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["悔棋"]
data modify storage chess:ui phase set value "fimel_card.game.12.chess.ui.undo_buttons.value_002"
# 原中文：["申请悔棋"]
execute if entity @e[tag=ch.current,scores={ch_undo=0},limit=1] run function chess:ui/button {code:6,label:{"translate":"fimel_card.game.12.chess.ui.undo_buttons.label_001","fallback":"申请悔棋"},color:"yellow"}
# 原中文：["悔棋申请已发出，等待对手回应。"]
execute unless entity @e[tag=ch.current,scores={ch_undo=0},limit=1] if score @s ch_side = @e[tag=ch.current,limit=1] ch_undo run data modify storage chess:ui phase set value "fimel_card.game.12.chess.ui.undo_buttons.value_001"
# 原中文：["同意悔棋"]
execute unless entity @e[tag=ch.current,scores={ch_undo=0},limit=1] unless score @s ch_side = @e[tag=ch.current,limit=1] ch_undo run function chess:ui/button {code:7,label:{"translate":"fimel_card.game.12.chess.ui.undo_buttons.label_002","fallback":"同意悔棋"},color:"green"}
# 原中文：["拒绝悔棋"]
execute unless entity @e[tag=ch.current,scores={ch_undo=0},limit=1] unless score @s ch_side = @e[tag=ch.current,limit=1] ch_undo run function chess:ui/button {code:8,label:{"translate":"fimel_card.game.12.chess.ui.undo_buttons.label_003","fallback":"拒绝悔棋"},color:"gray"}
