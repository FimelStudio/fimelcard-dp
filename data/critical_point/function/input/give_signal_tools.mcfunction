tag @s remove cp.signal_used
# 原中文：["本轮倾向出偏大的牌（Q）"]
item replace entity @s hotbar.7 with minecraft:black_dye[minecraft:item_name={"translate":"fimel_card.game.07.critical_point.items.text_003","fallback":"本轮倾向出偏大的牌（%1$s）","with":[{"keybind":"key.drop"}]},minecraft:custom_data={critical_point:{tool:'signal_big'}},minecraft:max_stack_size=1]
# 原中文：["本轮倾向出偏小的牌（Q）"]
item replace entity @s hotbar.8 with minecraft:white_dye[minecraft:item_name={"translate":"fimel_card.game.07.critical_point.items.text_004","fallback":"本轮倾向出偏小的牌（%1$s）","with":[{"keybind":"key.drop"}]},minecraft:custom_data={critical_point:{tool:'signal_small'}},minecraft:max_stack_size=1]
