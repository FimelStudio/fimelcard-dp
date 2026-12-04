# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["[命悬一线] 请在未签名书的第一页填写1–80字；原描述保留。"]
tellraw @s {"translate":"fimel_card.game.19.ito.input.reject.text_001","fallback":"[命悬一线] 请在未签名书的第一页填写1–80字；原描述保留。","color":"red"}
