# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$clear @s minecraft:paper[minecraft:custom_data~{ito:{tool:1b,kind:2,slot:$(slot)}}]
# 原中文：["数字 $(number) · 手牌$(slot)（Q出牌）","所有描述提交后，讨论好顺序再按Q出牌。"]
$give @s minecraft:paper[minecraft:item_model="card:ito/$(number)",minecraft:item_name={"translate":"fimel_card.game.19.ito.items.text_005","fallback":"数字 %1$s · 手牌%2$s（%3$s出牌）","with":[{"translate":"$(number)","fallback":"$(number)"},{"translate":"$(slot)","fallback":"$(slot)"},{"keybind":"key.drop"}]},minecraft:custom_data={ito:{tool:1b,kind:2,table:$(table),owner:$(owner),round:$(round),epoch:$(epoch),slot:$(slot)}},minecraft:max_stack_size=1,minecraft:lore=[{"translate":"fimel_card.game.19.ito.items.text_006","fallback":"所有描述提交后，讨论好顺序再按%1$s出牌。","with":[{"keybind":"key.drop"}],color:"yellow"}]]
