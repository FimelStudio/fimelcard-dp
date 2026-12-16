# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["出牌"]
execute if score @s un_pick matches 0..53 run function uno:ui/control {code:1,label:{"translate":"fimel_card.game.11.uno.ui.turn_controls.label_001","fallback":"出牌"},color:"white"}
# 原中文：["出牌并喊 UNO"]
execute if score @s un_pick matches 0..53 run function uno:ui/control {code:2,label:{"translate":"fimel_card.game.11.uno.ui.turn_controls.label_002","fallback":"出牌并喊 UNO"},color:"green"}
# 原中文：["摸一张"]
execute if entity @e[tag=un.current,scores={un_drew=0},limit=1] run function uno:ui/control {code:3,label:{"translate":"fimel_card.game.11.uno.ui.turn_controls.label_003","fallback":"摸一张"},color:"aqua"}
# 原中文：["摸后不出"]
execute if entity @e[tag=un.current,scores={un_drew=1},limit=1] run function uno:ui/control {code:4,label:{"translate":"fimel_card.game.11.uno.ui.turn_controls.label_004","fallback":"摸后不出"},color:"yellow"}
