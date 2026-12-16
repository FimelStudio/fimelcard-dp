# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["你的累计分：$(total)"]
$data modify storage ito:ui dialog.body append value {type:"minecraft:plain_message",width:440,contents:{"translate":"fimel_card.game.19.ito.red.score_row.text_001","fallback":"你的累计分：%1$s","with":[{"translate":"$(total)","fallback":"$(total)"}],color:"gold"}}
