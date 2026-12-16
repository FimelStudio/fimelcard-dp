# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["▶ 【乱武】"," 限定技：出牌阶段，其他存活角色依次向距离最近的另一名角色使用杀，否则失去1点体力；每局限一次。","点击发动；时机和费用在提交时复验。"]
$data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_luanwu.text_001","fallback":"▶ 【乱武】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_luanwu.text_002","fallback":" 限定技：出牌阶段，其他存活角色依次向距离最近的另一名角色使用杀，否则失去1点体力；每局限一次。","color":"gray"}],"click_event":{"action":"run_command","command":"trigger sgs_ui set $(command)"},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_luanwu.text_003","fallback":"点击发动；时机和费用在提交时复验。","color":"yellow"}}}}
