# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["【神速】"," 可跳过判定阶段和摸牌阶段，或跳过出牌阶段并弃置一张装备牌，各视为使用一张无距离限制的杀。两项可分别选择。"]
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_shensu.text_001","fallback":"【神速】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_shensu.text_002","fallback":" 可跳过判定阶段和摸牌阶段，或跳过出牌阶段并弃置一张装备牌，各视为使用一张无距离限制的杀。两项可分别选择。","color":"gray"}]}}
