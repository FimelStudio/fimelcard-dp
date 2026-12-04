# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["$(name)"]
$execute unless items entity @s hotbar.$(slot) * run return run item replace entity @s hotbar.$(slot) with minecraft:paper[minecraft:item_name={"translate":"fimel_card.game.15.aeroplane_chess.items.text_001","fallback":"%1$s","with":[{"translate":"$(name)","fallback":"$(name)"}]},minecraft:item_model="$(model)",minecraft:custom_data={aeroplane_chess:{tool:1b,action:$(action),table:$(table)}},minecraft:max_stack_size=1]
# 原中文：["$(name)"]
$give @s minecraft:paper[minecraft:item_name={"translate":"fimel_card.game.15.aeroplane_chess.items.text_001","fallback":"%1$s","with":[{"translate":"$(name)","fallback":"$(name)"}]},minecraft:item_model="$(model)",minecraft:custom_data={aeroplane_chess:{tool:1b,action:$(action),table:$(table)}},minecraft:max_stack_size=1]
