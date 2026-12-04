scoreboard players operation #ctx cp_ctx = @s cp_id
# 原中文：["发动唯一投票（Q）"]
execute as @a[tag=cp.player] if score @s cp_id = #ctx cp_ctx run item replace entity @s hotbar.7 with minecraft:red_dye[minecraft:item_name={"translate":"fimel_card.game.07.critical_point.items.text_001","fallback":"发动唯一投票（%1$s）","with":[{"keybind":"key.drop"}]},minecraft:custom_data={critical_point:{tool:'vote'}},minecraft:enchantment_glint_override=true,minecraft:max_stack_size=1]
# 原中文：["准备下一轮（Q）"]
execute as @a[tag=cp.player] if score @s cp_id = #ctx cp_ctx run item replace entity @s hotbar.8 with minecraft:lime_dye[minecraft:item_name={"translate":"fimel_card.game.07.critical_point.items.text_002","fallback":"准备下一轮（%1$s）","with":[{"keybind":"key.drop"}]},minecraft:custom_data={critical_point:{tool:'ready'}},minecraft:max_stack_size=1]
function critical_point:player/mark_audience
# 原中文：["现在可以讨论。任何人可按Q丢出红色染料发动整局唯一一次投票；若继续游戏，请按Q丢出绿色染料，全员准备后进入下一轮。"]
tellraw @a[tag=cp.audience] [{"translate":"fimel_card.game.07.critical_point.input.give_discussion_tools.text_001","fallback":"现在可以讨论。任何人可按%1$s丢出红色染料发动整局唯一一次投票；若继续游戏，请按%1$s丢出绿色染料，全员准备后进入下一轮。","with":[{"keybind":"key.drop"}],color:'yellow'}]
tag @a[tag=cp.audience] remove cp.audience

