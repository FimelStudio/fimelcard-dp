execute store result score #available sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon.id run scoreboard players add #available sgs_ctx 1
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.armor.id run scoreboard players add #available sgs_ctx 1
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.offhorse.id run scoreboard players add #available sgs_ctx 1
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.defhorse.id run scoreboard players add #available sgs_ctx 1
execute store result score #required sgs_ctx run data get storage sanguosha:runtime frame.need
scoreboard players operation #required sgs_ctx < #available sgs_ctx
execute unless score #cost_count sgs_ctx = #required sgs_ctx run scoreboard players set #selection_ok sgs_ctx 0
