# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["【奇才】"," 锁定技：使用锦囊时不受距离限制，其他目标限制仍须满足。"]
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_qicai.text_001","fallback":"【奇才】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_qicai.text_002","fallback":" 锁定技：使用锦囊时不受距离限制，其他目标限制仍须满足。","color":"gray"}]}}
