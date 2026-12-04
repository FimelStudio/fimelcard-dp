# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["[斗地主] 还没有轮到你。"]
tellraw @s {"translate":"fimel_card.game.10.doudizhu.action.not_turn.text_001","fallback":"[斗地主] 还没有轮到你。",color:"red"}
