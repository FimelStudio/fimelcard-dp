# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"text":"【完杀】","color":"light_purple","extra":[{"text":" 锁定技：你的回合内，除你及处于濒死状态的角色外，其他角色不能使用桃。","color":"gray"}]}}
