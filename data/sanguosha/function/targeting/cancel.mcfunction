scoreboard players set @s sgs_headmode 0
data remove entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.pending
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need run function sanguosha:prompt/pass
function sanguosha:input/sync
