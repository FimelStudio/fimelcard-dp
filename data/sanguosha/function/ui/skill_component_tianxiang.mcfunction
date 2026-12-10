# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"text":"【天香】","color":"light_purple","extra":[{"text":" 受到伤害时，可弃置一张红桃手牌，将此次伤害转移给一名其他角色；伤害结算结束且其存活时，其摸等于已损失体力值的牌。","color":"gray"}]}}
