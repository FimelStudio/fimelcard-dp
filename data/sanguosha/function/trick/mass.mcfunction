data modify storage sanguosha:runtime mass set from storage sanguosha:runtime frame
execute store result storage sanguosha:runtime mass.start int 1 run scoreboard players get @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_order
data modify storage sanguosha:runtime mass.amount set value 1
execute if data storage sanguosha:runtime mass{kind:14} run function sanguosha:grace/prepare with storage sanguosha:runtime mass
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 1 if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_count matches 6 run return run function sanguosha:trick/mass_direction with storage sanguosha:runtime mass
function sanguosha:trick/mass_enqueue with storage sanguosha:runtime mass
