$execute if items entity @s hotbar.$(slot) *[minecraft:custom_data~{love_letter:{hand:1b,card:$(card),epoch:$(epoch),owner:$(owner),table:$(table),slot:$(slot)}}] run return 0
# 本桌恢复物可让位给手牌；input/give 会补回恢复物，普通物品及其他桌恢复物仍受保护。
$execute if items entity @s hotbar.$(slot) * unless items entity @s hotbar.$(slot) *[minecraft:custom_data~{love_letter:{hand:1b}}] unless items entity @s hotbar.$(slot) minecraft:purple_dye[minecraft:custom_data~{love_letter:{tool:1b,reopen:1b,table:$(table)}}] run return 0
# 原中文：["$(name)"]
$item replace entity @s hotbar.$(slot) with minecraft:purple_dye[minecraft:item_model="card:love_letter/hand/$(model)",minecraft:item_name={"translate":"fimel_card.game.17.love_letter.items.text_005","fallback":"%1$s","with":[$(name)],italic:false},minecraft:custom_data={love_letter:{tool:1b,hand:1b,slot:$(slot),card:$(card),epoch:$(epoch),owner:$(owner),table:$(table)}}]
