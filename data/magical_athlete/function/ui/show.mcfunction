# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["$(title)","返回牌桌"]
$dialog show @s {type:"minecraft:multi_action",title:{"translate":"$(title)","fallback":"$(title)",color:"gold"},body:[{type:"minecraft:plain_message",width:470,contents:$(public)},{type:"minecraft:plain_message",width:470,contents:$(private)},{type:"minecraft:plain_message",width:470,contents:$(detail)}],columns:3,actions:$(buttons),exit_action:{label:{"translate":"fimel_card.game.23.magical_athlete.ui.show.text_001","fallback":"返回牌桌"},action:{type:"minecraft:run_command",command:"trigger ma_action set $(close)"}},pause:false,can_close_with_escape:true,after_action:"none"}
