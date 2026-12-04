# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["卡坦岛 · 瞄准建造","按 Q 使用"]
$item replace entity @s hotbar.0 with minecraft:paper[minecraft:custom_name={"translate":"fimel_card.game.21.catan.items.text_010","fallback":"卡坦岛 · 瞄准建造",color:"gold",italic:false},minecraft:item_model="minecraft:spyglass",minecraft:custom_data={catan:{tool:1b,action:1,table:$(table)}},minecraft:lore=[{"translate":"fimel_card.game.21.catan.items.text_011","fallback":"按 %1$s 使用","with":[{"keybind":"key.drop"}],color:"gray",italic:false}]]
