scoreboard players set #distance sgs_ctx 0
scoreboard players operation #from sgs_ctx = @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_order
scoreboard players operation #to sgs_ctx = @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_order
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 run function sanguosha:rules/count_between
scoreboard players set #living sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 run scoreboard players add #living sgs_ctx 1
scoreboard players operation #opposite sgs_ctx = #living sgs_ctx
scoreboard players operation #opposite sgs_ctx -= #distance sgs_ctx
scoreboard players operation #distance sgs_ctx < #opposite sgs_ctx
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.offhorse.id run scoreboard players remove #distance sgs_ctx 1
scoreboard players set #has_mashu sgs_ctx 0
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 13 run scoreboard players set #has_mashu sgs_ctx 1
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.skills[{key:"mashu"}] run scoreboard players set #has_mashu sgs_ctx 1
execute if score #has_mashu sgs_ctx matches 1 run scoreboard players remove #distance sgs_ctx 1
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.defhorse.id run scoreboard players add #distance sgs_ctx 1
execute if data storage sanguosha:runtime frame{zone:"offhorse"} run scoreboard players add #distance sgs_ctx 1
execute if score #distance sgs_ctx matches ..0 run scoreboard players set #distance sgs_ctx 1
