# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"text":"【放逐】","color":"light_purple","extra":[{"text":" 每受到一次伤害后，可令一名其他角色摸等于你已损失体力值的牌，然后将其武将牌翻面。","color":"gray"}]}}
