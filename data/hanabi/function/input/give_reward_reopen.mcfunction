# 原中文：["重新打开奖励选择（Q）"]
item replace entity @s hotbar.8 with minecraft:purple_dye[minecraft:item_name={"translate":"fimel_card.game.03.hanabi.items.text_032","fallback":"重新打开奖励选择（%1$s）","with":[{"keybind":"key.drop"}]},minecraft:custom_data={hanabi:{action:'reward_reopen'}},minecraft:enchantment_glint_override=true,minecraft:max_stack_size=1]
scoreboard players set @s hb_drop_reward 0
