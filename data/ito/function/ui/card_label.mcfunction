# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["手牌$(slot)：$(number) · 修改描述"]
$data modify storage ito:ui label set value {"translate":"fimel_card.game.19.ito.ui.card_label.label_001","fallback":"手牌%1$s：%2$s · 修改描述","with":[{"translate":"$(slot)","fallback":"$(slot)"},{"translate":"$(number)","fallback":"$(number)"}]}
