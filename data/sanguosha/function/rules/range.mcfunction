scoreboard players set #range sgs_ctx 1
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon.range store result score #range sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon.range
execute if data storage sanguosha:runtime frame{zone:"weapon"} run scoreboard players set #range sgs_ctx 1
