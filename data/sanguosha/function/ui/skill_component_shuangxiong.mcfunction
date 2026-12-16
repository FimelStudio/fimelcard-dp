# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["▶ 【双雄】"," 摸牌阶段可放弃通常摸牌并判定，获得判定牌；本回合可将与判定牌颜色不同的一张手牌当决斗使用。","点击发动；时机和费用在提交时复验。"]
$data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_shuangxiong.text_001","fallback":"▶ 【双雄】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_shuangxiong.text_002","fallback":" 摸牌阶段可放弃通常摸牌并判定，获得判定牌；本回合可将与判定牌颜色不同的一张手牌当决斗使用。","color":"gray"}],"click_event":{"action":"run_command","command":"trigger sgs_ui set $(command)"},"hover_event":{"action":"show_text","value":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_shuangxiong.text_003","fallback":"点击发动；时机和费用在提交时复验。","color":"yellow"}}}}
