# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"text":"【无双】","color":"light_purple","extra":[{"text":" 锁定技：杀需目标连续打出两张闪；决斗中，对方每次需连续打出两张杀。","color":"gray"}]}}
