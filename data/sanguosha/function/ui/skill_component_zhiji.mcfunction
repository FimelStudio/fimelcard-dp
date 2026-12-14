# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["【志继】"," 觉醒技：准备阶段开始时，若没有手牌，回复1点体力或摸两张牌，然后减1点体力上限并获得观星；每局限一次。"]
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_zhiji.text_001","fallback":"【志继】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_zhiji.text_002","fallback":" 觉醒技：准备阶段开始时，若没有手牌，回复1点体力或摸两张牌，然后减1点体力上限并获得观星；每局限一次。","color":"gray"}]}}
