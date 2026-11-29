# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute as @e[tag=gd.current,limit=1] unless score @s gd_auto matches 0..100 run function guandan:autopass/check
execute if entity @e[tag=gd.current,scores={gd_auto=1..100,gd_fastpass=1},limit=1] run data modify storage guandan:ui phase set value {text:"没有可跟的牌，5秒后自动不出。",color:"yellow"}
execute if entity @e[tag=gd.current,scores={gd_auto=1..100},limit=1] unless score @e[tag=gd.current,limit=1] gd_fastpass matches 1 run data modify storage guandan:ui phase set value {text:"没有可跟的牌，按正常操作时限等待，也可选择不出。",color:"yellow"}
execute unless score @e[tag=gd.current,limit=1] gd_auto matches 1..100 run function guandan:ui/button {code:20,label:"出牌",color:"aqua"}
execute unless score @e[tag=gd.current,limit=1] gd_auto matches 1..100 run function guandan:ui/button {code:24,label:"提示",color:"white"}
execute unless score @e[tag=gd.current,limit=1] gd_lastkind matches 0 run function guandan:ui/button {code:21,label:"不出",color:"red"}
