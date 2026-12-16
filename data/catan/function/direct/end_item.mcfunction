# 原中文：["请腾空游戏操作物品需要的快捷栏位置"]
execute if items entity @s hotbar.6 * unless items entity @s hotbar.6 *[minecraft:custom_data~{catan:{tool:1b}}] run return run title @s actionbar {"translate":"fimel_card.game.21.catan.direct.end_item.text_001","fallback":"请腾空游戏操作物品需要的快捷栏位置",color:"yellow"}
# 原中文：["结束回合（Q）"]
$item replace entity @s hotbar.6 with minecraft:paper[minecraft:item_model="minecraft:lime_dye",minecraft:custom_name={"translate":"fimel_card.game.21.catan.items.text_005","fallback":"结束回合（%1$s）","with":[{"keybind":"key.drop"}],color:"green"},minecraft:custom_data={catan:{tool:1b,action:29,table:$(table)}}]
