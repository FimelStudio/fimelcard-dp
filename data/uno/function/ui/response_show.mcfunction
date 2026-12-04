# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["[UNO] 点击这里重新打开响应。"]
$tellraw @s {"translate":"fimel_card.game.11.uno.ui.response_show.text_001","fallback":"[UNO] 点击这里重新打开响应。",color:"yellow",underlined:true,click_event:{action:"run_command",command:"trigger un_action set $(reopen)"}}
# 原中文：["UNO · 回应","返回游戏"]
$dialog show @s {type:"minecraft:multi_action",title:{"translate":"fimel_card.game.11.uno.ui.response_show.text_002","fallback":"UNO · 回应",color:"gold"},body:[{type:"minecraft:plain_message",width:400,contents:$(phase)}],columns:2,actions:$(controls),exit_action:{label:{"translate":"fimel_card.game.11.uno.ui.response_show.text_003","fallback":"返回游戏"},width:140},pause:false,can_close_with_escape:true,after_action:"close"}
