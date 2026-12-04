# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["[胡闹运动会] 局面或窗口已更新，请重新选择。"]
tellraw @s {"translate":"fimel_card.game.23.magical_athlete.ui.stale.text_001","fallback":"[胡闹运动会] 局面或窗口已更新，请重新选择。",color:"gray"}
function magical_athlete:ui/open
