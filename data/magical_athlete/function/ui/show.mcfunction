# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players set @s ct_ui_close 0
scoreboard players enable @s ct_ui_close
# 原中文：["$(title)","返回牌桌"]
$execute unless data storage magical_athlete:ui buttons[0] run return run function cardtable:dialog/text_only {title:{"translate":"$(title)","fallback":"$(title)",color:"gold"},body:[{type:"minecraft:plain_message",width:470,contents:$(public)},{type:"minecraft:plain_message",width:470,contents:$(private)},{type:"minecraft:plain_message",width:470,contents:$(detail)}],exit_action:{label:{"translate":"fimel_card.game.23.magical_athlete.ui.show.text_001","fallback":"返回牌桌"},action:{type:"minecraft:run_command",command:"trigger ma_action set $(close)"}}}
# 原中文：["$(title)","返回牌桌"]
$function cardtable:dialog/with_actions {title:{"translate":"$(title)","fallback":"$(title)",color:"gold"},body:[{type:"minecraft:plain_message",width:470,contents:$(public)},{type:"minecraft:plain_message",width:470,contents:$(private)},{type:"minecraft:plain_message",width:470,contents:$(detail)}],exit_action:{label:{"translate":"fimel_card.game.23.magical_athlete.ui.show.text_001","fallback":"返回牌桌"},action:{type:"minecraft:run_command",command:"trigger ma_action set $(close)"}},columns:3,actions:$(buttons)}
