# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["▶ 【驱虎】"," 出牌阶段限一次，与一名体力值大于你的角色拼点。赢则令其对其攻击范围内你选择的另一名角色造成1点伤害；没赢则其对你造成1点伤害。","点击发动；时机和费用在提交时复验。"]
$data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_quhu.text_001","fallback":"▶ 【驱虎】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_quhu.text_002","fallback":" 出牌阶段限一次，与一名体力值大于你的角色拼点。赢则令其对其攻击范围内你选择的另一名角色造成1点伤害；没赢则其对你造成1点伤害。","color":"gray"}],"click_event":{"action":"run_command","command":"trigger sgs_ui set $(command)"},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_quhu.text_003","fallback":"点击发动；时机和费用在提交时复验。","color":"yellow"}}}}
