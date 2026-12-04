# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["[问非所答] 请仅在第一页填写非空答案，点击完成后按Q。书已退回脚边。"]
tellraw @s {"translate":"fimel_card.game.08.wenfei.input.reject_answer.text_001","fallback":"[问非所答] 请仅在第一页填写非空答案，点击完成后按%1$s。书已退回脚边。","with":[{"keybind":"key.drop"}],color:"red"}
tag @e[tag=wq.drop,limit=1] add wq.rejected
data merge entity @e[tag=wq.drop,limit=1] {PickupDelay:0s,Motion:[0d,0d,0d]}
execute at @s run tp @e[tag=wq.drop,limit=1] ~ ~0.5 ~
