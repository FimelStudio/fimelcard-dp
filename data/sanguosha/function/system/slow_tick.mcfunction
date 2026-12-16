# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_clock 0
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_state matches 3 run scoreboard players remove @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_finish 5
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_state matches 3 if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_finish matches ..0 as @e[type=minecraft:marker,tag=sgs.current,limit=1] run return run function sanguosha:game/cleanup
execute as @a[tag=sgs.audience] run function sanguosha:hud/build
execute as @a[tag=sgs.audience] run function sanguosha:audio/tick
