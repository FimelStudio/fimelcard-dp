# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["和棋"]
data modify storage chess:ui phase set value "fimel_card.game.12.chess.ui.draw_buttons.value_002"
# 原中文：["提出和棋"]
execute if entity @e[tag=ch.current,scores={ch_draw=0},limit=1] run function chess:ui/button {code:2,label:{"translate":"fimel_card.game.12.chess.ui.draw_buttons.label_001","fallback":"提出和棋"},color:"yellow"}
# 原中文：["和棋申请已发出，等待对手回应。"]
execute unless entity @e[tag=ch.current,scores={ch_draw=0},limit=1] if score @s ch_side = @e[tag=ch.current,limit=1] ch_draw run data modify storage chess:ui phase set value "fimel_card.game.12.chess.ui.draw_buttons.value_001"
# 原中文：["同意和棋"]
execute unless entity @e[tag=ch.current,scores={ch_draw=0},limit=1] unless score @s ch_side = @e[tag=ch.current,limit=1] ch_draw run function chess:ui/button {code:3,label:{"translate":"fimel_card.game.12.chess.ui.draw_buttons.label_002","fallback":"同意和棋"},color:"green"}
# 原中文：["拒绝和棋"]
execute unless entity @e[tag=ch.current,scores={ch_draw=0},limit=1] unless score @s ch_side = @e[tag=ch.current,limit=1] ch_draw run function chess:ui/button {code:4,label:{"translate":"fimel_card.game.12.chess.ui.draw_buttons.label_003","fallback":"拒绝和棋"},color:"gray"}
# 原中文：["认领规则和棋"]
execute if score @s ch_side = @e[tag=ch.current,limit=1] ch_turn run function chess:ui/button {code:5,label:{"translate":"fimel_card.game.12.chess.ui.draw_buttons.label_004","fallback":"认领规则和棋"},color:"aqua"}
