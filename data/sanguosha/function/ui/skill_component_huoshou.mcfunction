# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"text":"【祸首】","color":"light_purple","extra":[{"text":" 锁定技：南蛮入侵对你无效；其他角色使用南蛮入侵时，你代替其成为伤害来源。","color":"gray"}]}}
