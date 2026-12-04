# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function aeroplane_chess:input/context
execute unless entity @s[tag=ac.actor] run return 0
function aeroplane_chess:ui/begin
# 原中文：["等待其他玩家"]
data modify storage aeroplane_chess:ui status set value "fimel_card.game.15.aeroplane_chess.ui.quick.value_001"
# 原中文：["投骰中"]
execute if score @e[tag=ac.current,limit=1] ac_state matches 2 run data modify storage aeroplane_chess:ui status set value "fimel_card.game.15.aeroplane_chess.ui.quick.value_003"
# 原中文：["飞机移动中"]
execute if score @e[tag=ac.current,limit=1] ac_state matches 4 run data modify storage aeroplane_chess:ui status set value "fimel_card.game.15.aeroplane_chess.ui.quick.value_004"
# 原中文：["撞机返航中"]
execute if score @e[tag=ac.current,limit=1] ac_state matches 6 run data modify storage aeroplane_chess:ui status set value "fimel_card.game.15.aeroplane_chess.ui.quick.value_005"
# 原中文：["对局结束"]
execute if score @e[tag=ac.current,limit=1] ac_state matches 5 run data modify storage aeroplane_chess:ui status set value "fimel_card.game.15.aeroplane_chess.ui.quick.value_006"
# 原中文：["投骰"]
execute if score @s ac_color = @e[tag=ac.current,limit=1] ac_turn if score @e[tag=ac.current,limit=1] ac_state matches 1 run function aeroplane_chess:ui/button {code:1,label:{"translate":"fimel_card.game.15.aeroplane_chess.ui.quick.label_001","fallback":"投骰"}}
# 原中文：["轮到你投骰"]
execute if score @s ac_color = @e[tag=ac.current,limit=1] ac_turn if score @e[tag=ac.current,limit=1] ac_state matches 1 run data modify storage aeroplane_chess:ui status set value "fimel_card.game.15.aeroplane_chess.ui.quick.value_002"
execute if score @s ac_color = @e[tag=ac.current,limit=1] ac_turn if score @e[tag=ac.current,limit=1] ac_state matches 3 run function aeroplane_chess:ui/planes
# 原中文：["认输"]
execute if score @e[tag=ac.current,limit=1] ac_state matches 1..4 run function aeroplane_chess:ui/button {code:6,label:{"translate":"fimel_card.game.15.aeroplane_chess.ui.quick.label_002","fallback":"认输"}}
# 原中文：["认输"]
execute if score @e[tag=ac.current,limit=1] ac_state matches 6 run function aeroplane_chess:ui/button {code:6,label:{"translate":"fimel_card.game.15.aeroplane_chess.ui.quick.label_002","fallback":"认输"}}
execute store result storage aeroplane_chess:ui dice int 1 run scoreboard players get @e[tag=ac.current,limit=1] ac_roll
function aeroplane_chess:ui/color_name
execute if data storage aeroplane_chess:ui buttons[0] run return run function aeroplane_chess:ui/show with storage aeroplane_chess:ui
function aeroplane_chess:ui/notice with storage aeroplane_chess:ui
