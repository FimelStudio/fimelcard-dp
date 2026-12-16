scoreboard players add @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_epoch 1
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_epoch matches 1000001.. run scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_epoch 1
function sanguosha:system/dirty
