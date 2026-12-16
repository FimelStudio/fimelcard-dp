# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function aeroplane_chess:ui/color_name
data modify storage aeroplane_chess:status color set from storage aeroplane_chess:ui color
execute store result storage aeroplane_chess:status dice int 1 run scoreboard players get @s ac_roll
# 原中文：["等待投骰"]
data modify storage aeroplane_chess:status phase set value "fimel_card.game.15.aeroplane_chess.ui.board_status.value_001"
# 原中文：["投骰中"]
execute if score @s ac_state matches 2 run data modify storage aeroplane_chess:status phase set value "fimel_card.game.15.aeroplane_chess.ui.board_status.value_002"
# 原中文：["选择飞机"]
execute if score @s ac_state matches 3 run data modify storage aeroplane_chess:status phase set value "fimel_card.game.15.aeroplane_chess.ui.board_status.value_003"
# 原中文：["飞机移动中"]
execute if score @s ac_state matches 4 run data modify storage aeroplane_chess:status phase set value "fimel_card.game.15.aeroplane_chess.ui.board_status.value_004"
# 原中文：["撞机返航中"]
execute if score @s ac_state matches 6 run data modify storage aeroplane_chess:status phase set value "fimel_card.game.15.aeroplane_chess.ui.board_status.value_005"
# 原中文：["对局结束"]
execute if score @s ac_state matches 5 run data modify storage aeroplane_chess:status phase set value "fimel_card.game.15.aeroplane_chess.ui.board_status.value_006"
function aeroplane_chess:ui/board_status_show with storage aeroplane_chess:status
