# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function aeroplane_chess:ui/begin
# 原中文：["确认认输"]
function aeroplane_chess:ui/button {code:7,label:{"translate":"fimel_card.game.15.aeroplane_chess.ui.resign.label_001","fallback":"确认认输"}}
# 原中文：["返回"]
function aeroplane_chess:ui/button {code:8,label:{"translate":"fimel_card.game.15.aeroplane_chess.ui.resign.label_002","fallback":"返回"}}
# 原中文：["认输后本方退出当前牌局"]
data modify storage aeroplane_chess:ui status set value "fimel_card.game.15.aeroplane_chess.ui.resign.value_001"
execute store result storage aeroplane_chess:ui dice int 1 run scoreboard players get @e[tag=ac.current,limit=1] ac_roll
function aeroplane_chess:ui/color_name
function aeroplane_chess:ui/show with storage aeroplane_chess:ui
