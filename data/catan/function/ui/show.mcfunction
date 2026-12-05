# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players set @s ct_ui_close 0
scoreboard players enable @s ct_ui_close
# 原中文：["$(title)","$(phase)","当前行动：","返回棋盘"]
$execute unless data storage catan:ui buttons[0] run return run function cardtable:dialog/text_only {title:{"translate":"$(title)","fallback":"$(title)",color:"gold"},body:[{type:"minecraft:plain_message",width:470,contents:{"translate":"$(phase)","fallback":"$(phase)",color:"yellow"}},{type:"minecraft:plain_message",width:470,contents:{"translate":"fimel_card.game.21.catan.ui.show.text_001","fallback":"当前行动：",color:"gray",extra:[$(turn_name)]}},{type:"minecraft:plain_message",width:470,contents:$(guidance)},{type:"minecraft:plain_message",width:470,contents:$(private)},{type:"minecraft:plain_message",width:470,contents:$(public)},{type:"minecraft:plain_message",width:470,contents:$(note)}],exit_action:{label:{"translate":"fimel_card.game.21.catan.ui.show.text_002","fallback":"返回棋盘"},action:{type:"minecraft:run_command",command:"trigger ct_ui_close set 1"}}}
# 原中文：["$(title)","$(phase)","当前行动：","返回棋盘"]
$function cardtable:dialog/with_actions {title:{"translate":"$(title)","fallback":"$(title)",color:"gold"},body:[{type:"minecraft:plain_message",width:470,contents:{"translate":"$(phase)","fallback":"$(phase)",color:"yellow"}},{type:"minecraft:plain_message",width:470,contents:{"translate":"fimel_card.game.21.catan.ui.show.text_001","fallback":"当前行动：",color:"gray",extra:[$(turn_name)]}},{type:"minecraft:plain_message",width:470,contents:$(guidance)},{type:"minecraft:plain_message",width:470,contents:$(private)},{type:"minecraft:plain_message",width:470,contents:$(public)},{type:"minecraft:plain_message",width:470,contents:$(note)}],exit_action:{label:{"translate":"fimel_card.game.21.catan.ui.show.text_002","fallback":"返回棋盘"},action:{type:"minecraft:run_command",command:"trigger ct_ui_close set 1"}},columns:$(columns),actions:$(buttons)}
