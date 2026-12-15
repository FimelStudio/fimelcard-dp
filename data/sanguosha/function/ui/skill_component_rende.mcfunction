# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["▶ 【仁德】"," 出牌阶段可将手牌交给其他角色；本阶段累计给出至少两张时，回复1点体力，每阶段仅回复一次。","点击发动；时机和费用在提交时复验。"]
$data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_rende.text_001","fallback":"▶ 【仁德】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_rende.text_002","fallback":" 出牌阶段可将手牌交给其他角色；本阶段累计给出至少两张时，回复1点体力，每阶段仅回复一次。","color":"gray"}],"click_event":{"action":"run_command","command":"trigger sgs_ui set $(command)"},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_rende.text_003","fallback":"点击发动；时机和费用在提交时复验。","color":"yellow"}}}}
