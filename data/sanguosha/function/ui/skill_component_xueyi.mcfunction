# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["【血裔】"," 主公技，锁定技：手牌上限增加其他存活群势力角色数的两倍。"]
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_xueyi.text_001","fallback":"【血裔】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_xueyi.text_002","fallback":" 主公技，锁定技：手牌上限增加其他存活群势力角色数的两倍。","color":"gray"}]}}
