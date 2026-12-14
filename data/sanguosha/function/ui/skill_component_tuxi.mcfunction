# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["【突袭】"," 摸牌阶段可放弃通常的两张摸牌，改为从一至两名其他角色手中各获得一张牌。"]
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_tuxi.text_001","fallback":"【突袭】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_tuxi.text_002","fallback":" 摸牌阶段可放弃通常的两张摸牌，改为从一至两名其他角色手中各获得一张牌。","color":"gray"}]}}
