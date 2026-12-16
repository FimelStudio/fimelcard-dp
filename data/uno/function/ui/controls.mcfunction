# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage uno:ui controls set value []
execute if entity @e[tag=un.current,scores={un_state=2},limit=1] if score @s un_seat = @e[tag=un.current,limit=1] un_turn run function uno:ui/turn_controls
# 原中文：["补喊 UNO"]
execute if entity @e[tag=un.current,scores={un_state=3},limit=1] if score @s un_seat = @e[tag=un.current,limit=1] un_pending run function uno:ui/control {code:5,label:{"translate":"fimel_card.game.11.uno.ui.controls.label_001","fallback":"补喊 UNO"},color:"green"}
# 原中文：["抓 UNO"]
execute if entity @e[tag=un.current,scores={un_state=3},limit=1] unless score @s un_seat = @e[tag=un.current,limit=1] un_pending run function uno:ui/control {code:6,label:{"translate":"fimel_card.game.11.uno.ui.controls.label_002","fallback":"抓 UNO"},color:"yellow"}
# 原中文：["接受：摸4并跳过"]
execute if entity @e[tag=un.current,scores={un_state=4},limit=1] if score @s un_seat = @e[tag=un.current,limit=1] un_challenger run function uno:ui/control {code:7,label:{"translate":"fimel_card.game.11.uno.ui.controls.label_003","fallback":"接受：摸4并跳过"},color:"yellow"}
# 原中文：["质疑 +4"]
execute if entity @e[tag=un.current,scores={un_state=4},limit=1] if score @s un_seat = @e[tag=un.current,limit=1] un_challenger run function uno:ui/control {code:8,label:{"translate":"fimel_card.game.11.uno.ui.controls.label_004","fallback":"质疑 +4"},color:"red"}
