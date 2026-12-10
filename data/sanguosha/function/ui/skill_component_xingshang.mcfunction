# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"text":"【行殇】","color":"light_purple","extra":[{"text":" 其他角色死亡时，可获得其全部手牌和装备牌；判定区的牌仍弃置。","color":"gray"}]}}
