# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"text":"▶ 【苦肉】","color":"light_purple","extra":[{"text":" 出牌阶段可失去1点体力，再摸两张牌；若进入濒死，先完成救援，存活后再摸牌。","color":"gray"}],"click_event":{"action":"run_command","command":"trigger sgs_ui set $(command)"},"hover_event":{"action":"show_text","value":{"text":"点击发动；时机和费用在提交时复验。","color":"yellow"}}}}
