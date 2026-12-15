# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["【集智】"," 每使用一张非延时锦囊时，可摸一张牌。"]
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_jizhi.text_001","fallback":"【集智】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_jizhi.text_002","fallback":" 每使用一张非延时锦囊时，可摸一张牌。","color":"gray"}]}}
