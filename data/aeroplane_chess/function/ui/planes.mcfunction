# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["选择一架飞机"]
data modify storage aeroplane_chess:ui status set value "fimel_card.game.15.aeroplane_chess.ui.planes.value_001"
scoreboard players operation #ui_color ac_ctx = @s ac_color
# 原中文：["1 号飞机"]
execute as @e[tag=ac.board,scores={ac_plane=0,ac_legal=1}] if score @s ac_color = #ui_color ac_ctx run function aeroplane_chess:ui/button {code:2,label:{"translate":"fimel_card.game.15.aeroplane_chess.ui.planes.label_001","fallback":"1 号飞机"}}
# 原中文：["2 号飞机"]
execute as @e[tag=ac.board,scores={ac_plane=1,ac_legal=1}] if score @s ac_color = #ui_color ac_ctx run function aeroplane_chess:ui/button {code:3,label:{"translate":"fimel_card.game.15.aeroplane_chess.ui.planes.label_002","fallback":"2 号飞机"}}
# 原中文：["3 号飞机"]
execute as @e[tag=ac.board,scores={ac_plane=2,ac_legal=1}] if score @s ac_color = #ui_color ac_ctx run function aeroplane_chess:ui/button {code:4,label:{"translate":"fimel_card.game.15.aeroplane_chess.ui.planes.label_003","fallback":"3 号飞机"}}
# 原中文：["4 号飞机"]
execute as @e[tag=ac.board,scores={ac_plane=3,ac_legal=1}] if score @s ac_color = #ui_color ac_ctx run function aeroplane_chess:ui/button {code:5,label:{"translate":"fimel_card.game.15.aeroplane_chess.ui.planes.label_004","fallback":"4 号飞机"}}
