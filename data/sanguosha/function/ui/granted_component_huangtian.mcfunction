# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"text":"▶ 【黄天】","color":"light_purple","extra":[{"text":" 主公技：其他群势力角色各自出牌阶段限一次，可交给你一张闪或闪电。","color":"gray"}],"click_event":{"action":"run_command","command":"trigger sgs_ui set $(command)"},"hover_event":{"action":"show_text","value":{"text":"点击发动；时机和费用在提交时复验。","color":"yellow"}}}}
