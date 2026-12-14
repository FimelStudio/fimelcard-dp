# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["▶ 【苦肉】"," 出牌阶段可失去1点体力，再摸两张牌；若进入濒死，先完成救援，存活后再摸牌。","点击发动；时机和费用在提交时复验。"]
$data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_kurou.text_001","fallback":"▶ 【苦肉】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_kurou.text_002","fallback":" 出牌阶段可失去1点体力，再摸两张牌；若进入濒死，先完成救援，存活后再摸牌。","color":"gray"}],"click_event":{"action":"run_command","command":"trigger sgs_ui set $(command)"},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_kurou.text_003","fallback":"点击发动；时机和费用在提交时复验。","color":"yellow"}}}}
