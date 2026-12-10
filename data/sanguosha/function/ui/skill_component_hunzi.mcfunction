# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"text":"【魂姿】","color":"light_purple","extra":[{"text":" 觉醒技：准备阶段开始时，若体力值为1，减1点体力上限并获得英姿和英魂；每局限一次。","color":"gray"}]}}
