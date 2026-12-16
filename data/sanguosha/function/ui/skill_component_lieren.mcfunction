# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["【烈刃】"," 使用杀对目标造成伤害后，可与其拼点；赢则获得其一张手牌或装备牌。"]
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_lieren.text_001","fallback":"【烈刃】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_lieren.text_002","fallback":" 使用杀对目标造成伤害后，可与其拼点；赢则获得其一张手牌或装备牌。","color":"gray"}]}}
