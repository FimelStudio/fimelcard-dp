# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["【奸雄】"," 每受到一次伤害后，可获得造成该伤害且仍在处理区的实体牌。"]
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_jianxiong.text_001","fallback":"【奸雄】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_jianxiong.text_002","fallback":" 每受到一次伤害后，可获得造成该伤害且仍在处理区的实体牌。","color":"gray"}]}}
