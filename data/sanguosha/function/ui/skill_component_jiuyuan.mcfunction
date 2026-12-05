# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"text":"【救援】","color":"light_purple","extra":[{"text":" 主公技：濒死时，其他吴势力角色对你使用的桃额外回复1点体力。","color":"gray"}]}}
