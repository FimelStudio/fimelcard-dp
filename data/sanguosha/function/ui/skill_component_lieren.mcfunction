# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"text":"【烈刃】","color":"light_purple","extra":[{"text":" 使用杀对目标造成伤害后，可与其拼点；赢则获得其一张手牌或装备牌。","color":"gray"}]}}
