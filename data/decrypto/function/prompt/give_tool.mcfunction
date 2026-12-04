# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
clear @s minecraft:purple_dye[minecraft:custom_data~{decrypto:{tool:'prompt'}}]
# 原中文：["填写电报提示（Q打开）"]
give @s minecraft:purple_dye[minecraft:item_name={"translate":"fimel_card.game.06.decrypto.items.text_006","fallback":"填写电报提示（%1$s打开）","with":[{"keybind":"key.drop"}]},minecraft:custom_data={decrypto:{tool:'prompt'}},minecraft:enchantment_glint_override=true,minecraft:max_stack_size=1]
# 原中文：["[谍报风云] 按Q丢出紫色染料，查看密码和己方词条，填写三条提示。每条最多24个字符；提交需要OP权限。关闭不保存草稿。"]
tellraw @s {"translate":"fimel_card.game.06.decrypto.prompt.give_tool.text_001","fallback":"[谍报风云] 按%1$s丢出紫色染料，查看密码和己方词条，填写三条提示。每条最多24个字符；提交需要OP权限。关闭不保存草稿。","with":[{"keybind":"key.drop"}],color:'yellow'}
