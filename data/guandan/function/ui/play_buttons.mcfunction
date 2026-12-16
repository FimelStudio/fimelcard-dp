# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute as @e[tag=gd.current,limit=1] unless score @s gd_auto matches 0..100 run function guandan:autopass/check
# 原中文：["没有可跟的牌，5秒后自动不出。"]
execute if entity @e[tag=gd.current,scores={gd_auto=1..100,gd_fastpass=1},limit=1] run data modify storage guandan:ui phase set value {"translate":"fimel_card.game.18.guandan.ui.play_buttons.text_001","fallback":"没有可跟的牌，5秒后自动不出。",color:"yellow"}
# 原中文：["没有可跟的牌，按正常操作时限等待，也可选择不出。"]
execute if entity @e[tag=gd.current,scores={gd_auto=1..100},limit=1] unless score @e[tag=gd.current,limit=1] gd_fastpass matches 1 run data modify storage guandan:ui phase set value {"translate":"fimel_card.game.18.guandan.ui.play_buttons.text_002","fallback":"没有可跟的牌，按正常操作时限等待，也可选择不出。",color:"yellow"}
# 原中文：["出牌"]
execute unless score @e[tag=gd.current,limit=1] gd_auto matches 1..100 run function guandan:ui/button {code:20,label:{"translate":"fimel_card.game.18.guandan.ui.play_buttons.label_001","fallback":"出牌"},color:"aqua"}
# 原中文：["提示"]
execute unless score @e[tag=gd.current,limit=1] gd_auto matches 1..100 run function guandan:ui/button {code:24,label:{"translate":"fimel_card.game.18.guandan.ui.play_buttons.label_002","fallback":"提示"},color:"white"}
# 原中文：["不出"]
execute unless score @e[tag=gd.current,limit=1] gd_lastkind matches 0 run function guandan:ui/button {code:21,label:{"translate":"fimel_card.game.18.guandan.ui.play_buttons.label_003","fallback":"不出"},color:"red"}
