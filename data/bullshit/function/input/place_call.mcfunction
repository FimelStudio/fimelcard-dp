# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["净他喵扯淡！（Q选择玩家）"]
$item replace entity @s hotbar.7 with minecraft:paper[minecraft:item_model='card:bullshit/call',minecraft:item_name={"translate":"fimel_card.game.05.bullshit.items.text_002","fallback":"净他喵扯淡！（%1$s选择玩家）","with":[{"keybind":"key.drop"}]},minecraft:custom_data={bullshit:{card:1b,kind:'call',table:$(table)}},minecraft:enchantment_glint_override=true,minecraft:max_stack_size=1]
