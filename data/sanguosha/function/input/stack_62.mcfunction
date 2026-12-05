# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$data modify storage sanguosha:input stack set value "minecraft:paper[minecraft:item_model=\"card:sanguosha/hand/062\",minecraft:max_stack_size=1,minecraft:custom_name={\"text\":\"贯石斧(♦5)\",\"color\":\"red\",\"italic\":false,\"font\":\"card:sanguosha/hud\"},minecraft:lore=[{\"text\":\"杀被闪抵消后，可弃两张牌，令此杀仍然命中；不能弃置贯\",\"color\":\"gray\",\"italic\":false},{\"text\":\"石斧自身支付。\",\"color\":\"gray\",\"italic\":false},{\"text\":\"\",\"italic\":false,\"color\":\"yellow\",\"extra\":[{\"keybind\":\"key.drop\"},{\"text\":\" 使用／响应；弃牌阶段弃置 · \"},{\"keybind\":\"key.swapOffhand\"},{\"text\":\" 结束出牌／确认选人\"}]},{\"text\":\"潜行并使用出牌键可打开完整手牌窗口。\",\"color\":\"dark_gray\",\"italic\":false}],minecraft:custom_data={sanguosha:{mirror:1b,hand:1b,id:62,table:$(table),owner:$(owner),epoch:$(epoch)}}]"
