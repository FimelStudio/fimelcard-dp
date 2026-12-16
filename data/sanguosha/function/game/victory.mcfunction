execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_state matches 2 run return 0
scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_state 3
scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_finish 140
scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait 0
data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue set value []
execute as @e[type=minecraft:marker,tag=sgs.current,limit=1] run function cardtable:session/finish
function sanguosha:feedback/victory
function sanguosha:system/bump
