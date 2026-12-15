# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["【烈弓】"," 出牌阶段使用杀指定目标后，若其手牌数不小于你的体力值，或不大于你的攻击范围，可令其不能用闪响应此杀。"]
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_liegong.text_001","fallback":"【烈弓】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_liegong.text_002","fallback":" 出牌阶段使用杀指定目标后，若其手牌数不小于你的体力值，或不大于你的攻击范围，可令其不能用闪响应此杀。","color":"gray"}]}}
