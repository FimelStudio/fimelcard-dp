# 原中文：["UNO 手牌（按Q打开）"]
$execute unless items entity @s hotbar.0 * run return run item replace entity @s hotbar.0 with minecraft:purple_dye[minecraft:item_model="card:uno/back",minecraft:item_name={"translate":"fimel_card.game.11.uno.items.text_001","fallback":"UNO 手牌（按%1$s打开）","with":[{"keybind":"key.drop"}]},minecraft:custom_data={uno:{tool:1b,table:$(table)}},minecraft:max_stack_size=1]
# 原中文：["UNO 手牌（按Q打开）"]
$give @s minecraft:purple_dye[minecraft:item_model="card:uno/back",minecraft:item_name={"translate":"fimel_card.game.11.uno.items.text_001","fallback":"UNO 手牌（按%1$s打开）","with":[{"keybind":"key.drop"}]},minecraft:custom_data={uno:{tool:1b,table:$(table)}},minecraft:max_stack_size=1]
# 原中文：["[UNO] 快捷栏第1格有其他物品，操作物已放入背包；挪空后按Q可归位。"]
tellraw @s {"translate":"fimel_card.game.11.uno.input.give_tool.text_001","fallback":"[UNO] 快捷栏第1格有其他物品，操作物已放入背包；挪空后按%1$s可归位。","with":[{"keybind":"key.drop"}],color:"yellow"}
