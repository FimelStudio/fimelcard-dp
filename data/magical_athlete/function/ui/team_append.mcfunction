# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：[" · $(points)分\n"]
$data modify storage magical_athlete:ui detail.extra append value {text:"",extra:[$(name),{"translate":"fimel_card.game.23.magical_athlete.ui.team_append.text_001","fallback":" · %1$s分\n","with":[{"translate":"$(points)","fallback":"$(points)"}],color:"gold"}]}
