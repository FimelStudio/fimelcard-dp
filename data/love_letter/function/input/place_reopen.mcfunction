# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 恢复入口固定在第9格，旧恢复物自动归位；不覆盖普通物品或目标选择道具。
$execute if items entity @s hotbar.8 minecraft:purple_dye[minecraft:custom_data~{love_letter:{reopen:1b,table:$(table)}}] run return 0
$clear @s minecraft:purple_dye[minecraft:custom_data~{love_letter:{reopen:1b,table:$(table)}}]
execute if items entity @s hotbar.8 * run return 0
$item replace entity @s hotbar.8 with minecraft:purple_dye[minecraft:item_name={"translate":"fimel_card.game.17.love_letter.items.text_002","fallback":"恢复对话框 · 按%1$s使用","with":[{"keybind":"key.drop"}],color:"light_purple",italic:false},minecraft:custom_data={love_letter:{tool:1b,reopen:1b,action:9,table:$(table)}},minecraft:max_stack_size=1]
