# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:runtime prompt set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt
data remove storage sanguosha:runtime prompt.auto_pass_ticks
execute as @a[tag=sgs.audience] if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need run scoreboard players set @s sgs_headmode 0
data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt
scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait 0
scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need 0
function sanguosha:system/bump
