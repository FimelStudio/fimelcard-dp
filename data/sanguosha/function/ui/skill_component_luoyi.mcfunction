# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"text":"【裸衣】","color":"light_purple","extra":[{"text":" 摸牌阶段可少摸一张，令你本回合以杀或决斗造成的伤害加1。","color":"gray"}]}}
