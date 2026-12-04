# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute if items entity @s hotbar.$(slot) * run return 0
# 原中文：["$(name)"]
$item replace entity @s hotbar.$(slot) with minecraft:purple_dye[minecraft:item_name={"translate":"fimel_card.game.17.love_letter.items.text_005","fallback":"%1$s","with":[$(name)]},minecraft:item_model="$(model)",minecraft:custom_data={love_letter:{tool:1b,action:$(action),table:$(table)}},minecraft:max_stack_size=1]
