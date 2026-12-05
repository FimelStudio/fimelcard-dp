# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_aimmode matches 1 run return 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 run function sanguosha:ui/target_button
