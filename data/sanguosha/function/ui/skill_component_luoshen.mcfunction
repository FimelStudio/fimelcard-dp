# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"text":"【洛神】","color":"light_purple","extra":[{"text":" 准备阶段可反复判定，黑色结果获得判定牌，红色结果结束；每次继续前可选择停止。","color":"gray"}]}}
