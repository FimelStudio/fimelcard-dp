# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$clear @s *[minecraft:custom_data~{ito:{tool:1b,kind:1,slot:$(slot)}}]
# 原中文：["手牌$(slot) · 描述书（Q提交）","仅你可见：数字$(number)","第一页写1–80字，完成后Q提交，不签名。"]
$give @s minecraft:writable_book[minecraft:item_name={"translate":"fimel_card.game.19.ito.items.text_001","fallback":"手牌%1$s · 描述书（%2$s提交）","with":[{"translate":"$(slot)","fallback":"$(slot)"},{"keybind":"key.drop"}]},minecraft:custom_data={ito:{tool:1b,kind:1,table:$(table),round:$(round),slot:$(slot)}},minecraft:writable_book_content=$(content),minecraft:lore=[{"translate":"fimel_card.game.19.ito.items.text_002","fallback":"仅你可见：数字%1$s","with":[{"translate":"$(number)","fallback":"$(number)"}],color:"gold"},{"translate":"fimel_card.game.19.ito.items.text_003","fallback":"第一页写1–80字，完成后%1$s提交，不签名。","with":[{"keybind":"key.drop"}],color:"yellow"}]]
