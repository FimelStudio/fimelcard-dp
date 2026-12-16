data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.ext.niepan set value 1b
execute as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:death/discard_all
scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_chain 0
scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_face 0
scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hp 3
scoreboard players operation @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hp < @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_maxhp
scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_dying 0
execute as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:deck/draw {n:3}
function sanguosha:feedback/skill {key:"niepan"}
function sanguosha:system/bump
