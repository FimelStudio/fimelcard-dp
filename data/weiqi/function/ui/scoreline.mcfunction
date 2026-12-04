# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["$(area_title)：黑$(barea) / 白$(warea)\n空地 黑$(bterrit) / 白$(wterrit) · 未定/公气$(neutral)\n含贴目得分：黑$(bscore_label) / 白$(wscore_label)\n复盘手数：$(review)"]
$data modify storage weiqi:ui scoreline set value {"translate":"fimel_card.game.20.weiqi.ui.scoreline.text_001","fallback":"%1$s：黑%2$s / 白%3$s\n空地 黑%4$s / 白%5$s · 未定/公气%6$s\n含贴目得分：黑%7$s / 白%8$s\n复盘手数：%9$s","with":[{"translate":"$(area_title)","fallback":"$(area_title)"},{"translate":"$(barea)","fallback":"$(barea)"},{"translate":"$(warea)","fallback":"$(warea)"},{"translate":"$(bterrit)","fallback":"$(bterrit)"},{"translate":"$(wterrit)","fallback":"$(wterrit)"},{"translate":"$(neutral)","fallback":"$(neutral)"},{"translate":"$(bscore_label)","fallback":"$(bscore_label)"},{"translate":"$(wscore_label)","fallback":"$(wscore_label)"},{"translate":"$(review)","fallback":"$(review)"}],"color":"gray"}
