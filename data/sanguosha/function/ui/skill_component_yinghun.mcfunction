# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["【英魂】"," 准备阶段若已受伤，可令一名其他角色摸X张再弃一张，或摸一张再弃X张；X为你已损失的体力值。"]
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_yinghun.text_001","fallback":"【英魂】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_yinghun.text_002","fallback":" 准备阶段若已受伤，可令一名其他角色摸X张再弃一张，或摸一张再弃X张；X为你已损失的体力值。","color":"gray"}]}}
