# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players set #occupied hb_ctx 0
execute if items entity @s hotbar.8 * run scoreboard players set #occupied hb_ctx 1
# 原中文：["提示队友（Q）"]
$execute unless score #occupied hb_ctx matches 1 run item replace entity @s hotbar.8 with minecraft:firework_star[minecraft:item_name={"translate":"fimel_card.game.03.hanabi.items.text_033","fallback":"提示队友（%1$s）","with":[{"keybind":"key.drop"}]},minecraft:custom_data={hanabi:{action:"hint",table:$(table)}},minecraft:enchantment_glint_override=true,minecraft:max_stack_size=1]
# 原中文：["提示队友（Q）"]
$execute if score #occupied hb_ctx matches 1 run give @s minecraft:firework_star[minecraft:item_name={"translate":"fimel_card.game.03.hanabi.items.text_033","fallback":"提示队友（%1$s）","with":[{"keybind":"key.drop"}]},minecraft:custom_data={hanabi:{action:"hint",table:$(table)}},minecraft:enchantment_glint_override=true,minecraft:max_stack_size=1]
