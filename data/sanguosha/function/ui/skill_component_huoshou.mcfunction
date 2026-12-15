# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["【祸首】"," 锁定技：南蛮入侵对你无效；其他角色使用南蛮入侵时，你代替其成为伤害来源。"]
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_huoshou.text_001","fallback":"【祸首】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_huoshou.text_002","fallback":" 锁定技：南蛮入侵对你无效；其他角色使用南蛮入侵时，你代替其成为伤害来源。","color":"gray"}]}}
