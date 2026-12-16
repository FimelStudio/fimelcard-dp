# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
clear @s minecraft:purple_dye[minecraft:custom_data~{ito:{tool:1b,kind:0}}]
# 原中文：["命悬一线 · Q查看手牌／描述"]
$give @s minecraft:purple_dye[minecraft:item_name={"translate":"fimel_card.game.19.ito.items.text_004","fallback":"命悬一线 · %1$s查看手牌／描述","with":[{"keybind":"key.drop"}]},minecraft:custom_data={ito:{tool:1b,kind:0,table:$(table)}},minecraft:max_stack_size=1]
