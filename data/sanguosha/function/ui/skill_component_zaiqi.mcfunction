# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"text":"【再起】","color":"light_purple","extra":[{"text":" 摸牌阶段若已受伤，可放弃通常摸牌，亮出等于已损失体力值的牌；每张红桃令你回复1点体力并弃置，其余牌收入手牌。","color":"gray"}]}}
