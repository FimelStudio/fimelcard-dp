data modify storage sanguosha:runtime mass set from storage sanguosha:runtime frame
execute store result storage sanguosha:runtime mass.start int 1 run scoreboard players get @e[type=minecraft:marker,tag=sgs.source,limit=1] sgs_order
function sanguosha:trick/mass_enqueue with storage sanguosha:runtime mass
