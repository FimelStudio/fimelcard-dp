# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["【涅槃】"," 限定技：濒死时，可弃置手牌、装备和判定区的全部牌，解除连环并翻回正面，摸三张牌，将体力回复至3点；每局限一次。"]
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_niepan.text_001","fallback":"【涅槃】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_niepan.text_002","fallback":" 限定技：濒死时，可弃置手牌、装备和判定区的全部牌，解除连环并翻回正面，摸三张牌，将体力回复至3点；每局限一次。","color":"gray"}]}}
