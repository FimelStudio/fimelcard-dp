# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$data modify storage sanguosha:input stack set value "minecraft:paper[minecraft:item_model=\"card:sanguosha/hand/090\",minecraft:max_stack_size=1,minecraft:custom_name={\"text\":\"乐不思蜀(♣6)\",\"color\":\"white\",\"italic\":false,\"font\":\"card:sanguosha/hud\"},minecraft:lore=[{\"text\":\"放入另一名角色判定区；其判定阶段若结果不是红桃，跳过\",\"color\":\"gray\",\"italic\":false},{\"text\":\"本回合出牌阶段。\",\"color\":\"gray\",\"italic\":false},{\"text\":\"\",\"italic\":false,\"color\":\"yellow\",\"extra\":[{\"keybind\":\"key.drop\"},{\"text\":\" 使用／响应；弃牌阶段弃置 · \"},{\"keybind\":\"key.swapOffhand\"},{\"text\":\" 结束出牌／确认选人\"}]},{\"text\":\"潜行并使用出牌键可打开完整手牌窗口。\",\"color\":\"dark_gray\",\"italic\":false}],minecraft:custom_data={sanguosha:{mirror:1b,hand:1b,id:90,table:$(table),owner:$(owner),epoch:$(epoch)}}]"
