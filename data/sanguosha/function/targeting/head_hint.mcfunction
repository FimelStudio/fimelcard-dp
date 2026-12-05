# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui head_hint set value {text:"已选：",color:"yellow",extra:[]}
data modify storage sanguosha:ui selected_targets set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.pending.targets
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 run data modify storage sanguosha:ui selected_targets set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.targets
execute as @e[type=minecraft:marker,tag=sgs.board] run function sanguosha:targeting/hint_name
data modify storage sanguosha:ui head_hint.extra append value {"text":" · Q选择／取消 · F确认 · 第9格Q取消","color":"white"}
title @s actionbar {nbt:"head_hint",storage:"sanguosha:ui",interpret:true}
