clear @s minecraft:paper[minecraft:custom_data~{decrypto:{tool:'guess'}}]
clear @s minecraft:purple_dye[minecraft:custom_data~{decrypto:{tool:'guess'}}]
# 原中文：["提交密码（按Q选择）"]
give @s minecraft:purple_dye[minecraft:item_name={"translate":"fimel_card.game.06.decrypto.items.text_004","fallback":"提交密码（按%1$s选择）","with":[{"keybind":"key.drop"}]},minecraft:custom_data={decrypto:{tool:'guess'}},minecraft:enchantment_glint_override=true,minecraft:max_stack_size=1]
scoreboard players set @s dc_drop_guess 0
