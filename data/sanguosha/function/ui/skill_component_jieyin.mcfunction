# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"text":"▶ 【结姻】","color":"light_purple","extra":[{"text":" 出牌阶段限一次，弃两张手牌，与一名已受伤的其他男性角色各回复1点体力。","color":"gray"}],"click_event":{"action":"run_command","command":"trigger sgs_ui set $(command)"},"hover_event":{"action":"show_text","value":{"text":"点击发动；时机和费用在提交时复验。","color":"yellow"}}}}
