# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["【颂威】"," 主公技：其他魏势力角色的黑色判定牌生效后，其可令你摸一张牌。"]
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_songwei.text_001","fallback":"【颂威】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_songwei.text_002","fallback":" 主公技：其他魏势力角色的黑色判定牌生效后，其可令你摸一张牌。","color":"gray"}]}}
