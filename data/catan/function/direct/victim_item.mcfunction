$execute if items entity @s hotbar.$(side) * unless items entity @s hotbar.$(side) *[minecraft:custom_data~{catan:{tool:1b}}] run return run function catan:direct/space
# 原中文：["偷取："]
$item replace entity @s hotbar.$(side) with minecraft:paper[minecraft:item_model="minecraft:player_head",minecraft:custom_name={"translate":"fimel_card.game.21.catan.items.text_009","fallback":"偷取：",color:"red",italic:false,extra:[$(name)]},minecraft:custom_data={catan:{tool:1b,control:1b,action:40$(side),table:$(table),epoch:$(epoch)}}]
