# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute if items entity @s hotbar.8 minecraft:paper[minecraft:item_model="card:sanguosha/back",minecraft:max_stack_size=1,minecraft:custom_name={"text":"对局菜单","color":"gold","italic":false},minecraft:lore=[{"text":"","color":"yellow","italic":false,"extra":[{"keybind":"key.drop"},{"text":" 打开手牌或重新打开误关的响应窗口；弃牌阶段可在窗口中选牌弃置。手持此道具按 "},{"keybind":"key.swapOffhand"},{"text":" 结束出牌，没手牌时也可使用。"}]}],minecraft:custom_data={sanguosha:{mirror:1b,menu:1b,table:$(table),owner:$(owner),epoch:$(epoch)}}] run return 0
execute if items entity @s hotbar.8 * unless items entity @s hotbar.8 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run return 0
$item replace entity @s hotbar.8 with minecraft:paper[minecraft:item_model="card:sanguosha/back",minecraft:max_stack_size=1,minecraft:custom_name={"text":"对局菜单","color":"gold","italic":false},minecraft:lore=[{"text":"","color":"yellow","italic":false,"extra":[{"keybind":"key.drop"},{"text":" 打开手牌或重新打开误关的响应窗口；弃牌阶段可在窗口中选牌弃置。手持此道具按 "},{"keybind":"key.swapOffhand"},{"text":" 结束出牌，没手牌时也可使用。"}]}],minecraft:custom_data={sanguosha:{mirror:1b,menu:1b,table:$(table),owner:$(owner),epoch:$(epoch)}}]
