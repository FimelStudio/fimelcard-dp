$execute if items entity @s hotbar.$(slot) minecraft:player_head[minecraft:custom_data~{sanguosha:{mirror:1b,head:1b,target:$(target),owner:$(owner),table:$(table),epoch:$(epoch)}}] run return 0
$execute if items entity @s hotbar.$(slot) * unless items entity @s hotbar.$(slot) *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run return 0
$item replace entity @s hotbar.$(slot) with minecraft:player_head[minecraft:profile=$(profile),minecraft:custom_name=$(name),minecraft:custom_data={sanguosha:{mirror:1b,head:1b,target:$(target),owner:$(owner),table:$(table),epoch:$(epoch)}}]
