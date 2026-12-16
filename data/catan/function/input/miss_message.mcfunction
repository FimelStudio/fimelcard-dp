# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["[卡坦岛] $(miss)"]
$tellraw @s {"translate":"fimel_card.game.21.catan.input.miss_message.text_001","fallback":"[卡坦岛] %1$s","with":[{"translate":"$(miss)","fallback":"$(miss)"}],color:"yellow"}
