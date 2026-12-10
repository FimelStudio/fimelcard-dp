# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"text":"【志继】","color":"light_purple","extra":[{"text":" 觉醒技：准备阶段开始时，若没有手牌，回复1点体力或摸两张牌，然后减1点体力上限并获得观星；每局限一次。","color":"gray"}]}}
