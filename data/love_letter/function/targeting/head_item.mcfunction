$execute if items entity @s hotbar.$(head_slot) *[minecraft:custom_data~{love_letter:{head:1b,table:$(table),owner:$(owner),epoch:$(epoch),target:$(target)}}] run return 0
$execute if items entity @s hotbar.$(head_slot) * unless items entity @s hotbar.$(head_slot) *[minecraft:custom_data~{love_letter:{tool:1b}}] run return 0
# 原中文：[" · Q 指定目标"]
$item replace entity @s hotbar.$(head_slot) with minecraft:player_head[minecraft:profile={id:$(uuid)},minecraft:item_name=[$(head_name),{"translate":"fimel_card.game.17.love_letter.items.text_004","fallback":" · %1$s 指定目标","with":[{"keybind":"key.drop"}],color:"yellow",italic:false}],minecraft:max_stack_size=1,minecraft:custom_data={love_letter:{tool:1b,head:1b,table:$(table),owner:$(owner),epoch:$(epoch),target:$(target)}}]
