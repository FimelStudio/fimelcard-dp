# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["本场阵容已提交，等待其他队伍选择。"]
data modify storage magical_athlete:ui detail.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.lineup_wait.text_001","fallback":"本场阵容已提交，等待其他队伍选择。",color:"gray"}
