# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute store result score #reopen_have un_ctx run clear @s minecraft:purple_dye[minecraft:custom_data~{uno:{reopen:1b,table:$(table)}}] 0
execute if score #reopen_have un_ctx matches 1.. run return 0
clear @s minecraft:purple_dye[minecraft:custom_data~{uno:{reopen:1b}}]
# 原中文：["恢复对话框 · 按Q使用"]
$give @s minecraft:purple_dye[minecraft:item_name={"translate":"fimel_card.game.11.uno.items.text_002","fallback":"恢复对话框 · 按%1$s使用","with":[{"keybind":"key.drop"}],color:"light_purple",italic:false},minecraft:custom_data={uno:{reopen:1b,action:9,table:$(table)}},minecraft:max_stack_size=1]
