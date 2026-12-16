# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["▶ 【黄天】"," 主公技：其他群势力角色各自出牌阶段限一次，可交给你一张闪或闪电。","点击发动；时机和费用在提交时复验。"]
$data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.granted_component_huangtian.text_001","fallback":"▶ 【黄天】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.granted_component_huangtian.text_002","fallback":" 主公技：其他群势力角色各自出牌阶段限一次，可交给你一张闪或闪电。","color":"gray"}],"click_event":{"action":"run_command","command":"trigger sgs_ui set $(command)"},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.granted_component_huangtian.text_003","fallback":"点击发动；时机和费用在提交时复验。","color":"yellow"}}}}
