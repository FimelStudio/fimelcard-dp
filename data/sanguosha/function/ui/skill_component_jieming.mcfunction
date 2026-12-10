# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"text":"【节命】","color":"light_purple","extra":[{"text":" 每受到1点伤害后，可令一名角色将手牌补至其体力上限，至多补至5张。","color":"gray"}]}}
