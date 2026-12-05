# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$data modify storage sanguosha:input stack set value "minecraft:paper[minecraft:item_model=\"card:sanguosha/hand/047\",minecraft:max_stack_size=1,minecraft:custom_name={\"text\":\"顺手牵羊(♠J)\",\"color\":\"white\",\"italic\":false,\"font\":\"card:sanguosha/hud\"},minecraft:lore=[{\"text\":\"获得距离1以内另一名角色手牌、装备区或判定区的一张牌\",\"color\":\"gray\",\"italic\":false},{\"text\":\"。\",\"color\":\"gray\",\"italic\":false},{\"text\":\"\",\"italic\":false,\"color\":\"yellow\",\"extra\":[{\"keybind\":\"key.drop\"},{\"text\":\" 使用／响应；弃牌阶段弃置 · \"},{\"keybind\":\"key.swapOffhand\"},{\"text\":\" 结束出牌／确认选人\"}]},{\"text\":\"潜行并使用出牌键可打开完整手牌窗口。\",\"color\":\"dark_gray\",\"italic\":false}],minecraft:custom_data={sanguosha:{mirror:1b,hand:1b,id:47,table:$(table),owner:$(owner),epoch:$(epoch)}}]"
