# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["【狂骨】"," 锁定技：每对与你距离不大于1的角色造成1点伤害后，回复1点体力。距离在此次伤害扣减体力前确定。"]
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_kuanggu.text_001","fallback":"【狂骨】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_kuanggu.text_002","fallback":" 锁定技：每对与你距离不大于1的角色造成1点伤害后，回复1点体力。距离在此次伤害扣减体力前确定。","color":"gray"}]}}
