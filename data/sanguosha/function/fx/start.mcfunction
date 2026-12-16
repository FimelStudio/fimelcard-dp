execute unless data storage sanguosha:fx args.targets[0] run return 0
scoreboard players add #flight_serial sgs_ctx 1
execute store result storage sanguosha:fx args.id int 1 run scoreboard players get #flight_serial sgs_ctx
execute store result storage sanguosha:fx args.table int 1 run scoreboard players get @e[type=minecraft:marker,tag=sgs.current,limit=1] ct_id
execute at @e[type=minecraft:marker,tag=sgs.current,limit=1] summon minecraft:marker run function sanguosha:fx/init
