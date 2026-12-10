# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"text":"【帷幕】","color":"light_purple","extra":[{"text":" 锁定技：不能成为黑色锦囊牌的目标，包括黑色延时锦囊。","color":"gray"}]}}
