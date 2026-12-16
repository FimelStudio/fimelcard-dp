data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.ext.hunzi set value 1b
scoreboard players remove @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_maxhp 1
scoreboard players operation @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hp < @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_maxhp
data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.skills append from storage sanguosha:catalog skills[{key:"yingzi"}]
data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.skills append from storage sanguosha:catalog skills[{key:"yinghun"}]
function sanguosha:feedback/skill {key:"hunzi"}
function sanguosha:system/bump
