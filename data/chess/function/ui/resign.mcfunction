# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 认输在行棋、动画、升变阶段均可使用；始终经过确认按钮。
function chess:ui/begin
# 原中文：["确认认输？"]
data modify storage chess:ui phase set value "fimel_card.game.12.chess.ui.resign.value_001"
# 原中文：["确认认输"]
function chess:ui/button {code:1,label:{"translate":"fimel_card.game.12.chess.ui.resign.label_001","fallback":"确认认输"},color:"red"}
function chess:ui/show with storage chess:ui
tag @a[tag=ch.actor] remove ch.actor
