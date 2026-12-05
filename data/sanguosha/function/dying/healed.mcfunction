scoreboard players set #heal sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 0 if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_role matches 1 if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 15 unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_seat = @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_seat if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.kingdom{key:"wu"} run scoreboard players set #heal sgs_ctx 2
execute store result storage sanguosha:runtime heal.n int 1 run scoreboard players get #heal sgs_ctx
execute as @e[type=minecraft:marker,tag=sgs.target,limit=1] run function sanguosha:health/heal with storage sanguosha:runtime heal
data modify storage sanguosha:runtime frame.fn set value "sanguosha:dying/seek"
function sanguosha:queue/copy
