execute store result score #give_count sgs_ctx run data get storage sanguosha:runtime frame.selected
scoreboard players operation @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_rende += #give_count sgs_ctx
function sanguosha:skill/give_selected
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_rende matches 2.. if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_rendeheal matches 0 as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:health/heal {n:1}
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_rende matches 2.. run scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_rendeheal 1
function sanguosha:feedback/skill {key:"rende"}
