# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["▶ 【乱击】"," 可将两张花色相同的手牌当万箭齐发使用。","点击发动；时机和费用在提交时复验。"]
$data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_luanji.text_001","fallback":"▶ 【乱击】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_luanji.text_002","fallback":" 可将两张花色相同的手牌当万箭齐发使用。","color":"gray"}],"click_event":{"action":"run_command","command":"trigger sgs_ui set $(command)"},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_luanji.text_003","fallback":"点击发动；时机和费用在提交时复验。","color":"yellow"}}}}
