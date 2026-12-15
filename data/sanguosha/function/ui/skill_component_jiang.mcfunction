# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["【激昂】"," 使用决斗或红色杀指定目标后，或成为决斗或红色杀的目标后，可摸一张牌。"]
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_jiang.text_001","fallback":"【激昂】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_jiang.text_002","fallback":" 使用决斗或红色杀指定目标后，或成为决斗或红色杀的目标后，可摸一张牌。","color":"gray"}]}}
