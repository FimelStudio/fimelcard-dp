# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["【铁骑】"," 对目标使用杀时可判定，红色结果令目标不能用闪响应这张杀。"]
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_tieji.text_001","fallback":"【铁骑】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_tieji.text_002","fallback":" 对目标使用杀时可判定，红色结果令目标不能用闪响应这张杀。","color":"gray"}]}}
