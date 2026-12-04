# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["UNO · 手牌","顶牌："," · 当前颜色："," · $(direction)\n已选：","返回游戏"]
$dialog show @s {type:"minecraft:multi_action",title:{"translate":"fimel_card.game.11.uno.ui.show.text_001","fallback":"UNO · 手牌",color:"gold"},body:[{type:"minecraft:plain_message",width:460,contents:$(phase)},{type:"minecraft:plain_message",width:460,contents:[{"translate":"fimel_card.game.11.uno.ui.show.text_002","fallback":"顶牌：",color:"gray"},$(top),{"translate":"fimel_card.game.11.uno.ui.show.text_003","fallback":" · 当前颜色：",color:"gray"},$(color),{"translate":"fimel_card.game.11.uno.ui.show.text_004","fallback":" · %1$s\n已选：","with":[{"translate":"$(direction)","fallback":"$(direction)"}],color:"gray"},$(selected)]},{type:"minecraft:plain_message",width:460,contents:$(grid)}],columns:3,actions:$(controls),exit_action:{label:{"translate":"fimel_card.game.11.uno.ui.show.text_005","fallback":"返回游戏"},width:140,action:{type:"minecraft:run_command",command:"trigger un_action set $(close)"}},pause:false,can_close_with_escape:true,after_action:"none"}
