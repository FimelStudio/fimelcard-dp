# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["【鬼才】"," 判定牌生效前，可用一张手牌替换判定牌；原判定牌弃置。"]
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_guicai.text_001","fallback":"【鬼才】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_guicai.text_002","fallback":" 判定牌生效前，可用一张手牌替换判定牌；原判定牌弃置。","color":"gray"}]}}
