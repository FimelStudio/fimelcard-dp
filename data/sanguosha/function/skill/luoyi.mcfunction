scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_luoyi 1
execute as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:deck/draw {n:1}
function sanguosha:feedback/skill {key:"luoyi"}
