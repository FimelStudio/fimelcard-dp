# 原中文：["打开最终投票（Q）"]
item replace entity @s hotbar.8 with minecraft:purple_dye[minecraft:item_name={"translate":"fimel_card.game.07.critical_point.items.text_005","fallback":"打开最终投票（%1$s）","with":[{"keybind":"key.drop"}]},minecraft:custom_data={critical_point:{tool:'vote_reopen'}},minecraft:enchantment_glint_override=true,minecraft:max_stack_size=1]
scoreboard players set @s cp_drop_reopen 0
