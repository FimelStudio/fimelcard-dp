# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"text":"【巨象】","color":"light_purple","extra":[{"text":" 锁定技：南蛮入侵对你无效；其他角色使用的实体南蛮入侵结算完毕后，你获得该牌。","color":"gray"}]}}
