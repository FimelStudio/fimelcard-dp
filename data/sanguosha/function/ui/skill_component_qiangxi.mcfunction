# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["▶ 【强袭】"," 出牌阶段限一次，失去1点体力或弃置一张武器牌，对攻击范围内一名其他角色造成1点普通伤害；弃置武器时按失去武器后的范围判断。","点击发动；时机和费用在提交时复验。"]
$data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_qiangxi.text_001","fallback":"▶ 【强袭】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_qiangxi.text_002","fallback":" 出牌阶段限一次，失去1点体力或弃置一张武器牌，对攻击范围内一名其他角色造成1点普通伤害；弃置武器时按失去武器后的范围判断。","color":"gray"}],"click_event":{"action":"run_command","command":"trigger sgs_ui set $(command)"},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_qiangxi.text_003","fallback":"点击发动；时机和费用在提交时复验。","color":"yellow"}}}}
