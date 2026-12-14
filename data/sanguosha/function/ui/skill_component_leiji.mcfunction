# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["【雷击】"," 每当你使用或打出闪时，可令一名角色判定；若结果为黑桃，你对其造成2点雷电伤害。"]
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_leiji.text_001","fallback":"【雷击】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_leiji.text_002","fallback":" 每当你使用或打出闪时，可令一名角色判定；若结果为黑桃，你对其造成2点雷电伤害。","color":"gray"}]}}
