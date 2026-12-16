# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["你的队伍：$(points)分"]
$data modify storage magical_athlete:ui private set value {"translate":"fimel_card.game.23.magical_athlete.ui.private_summary.text_001","fallback":"你的队伍：%1$s分","with":[{"translate":"$(points)","fallback":"$(points)"}],color:"aqua"}
