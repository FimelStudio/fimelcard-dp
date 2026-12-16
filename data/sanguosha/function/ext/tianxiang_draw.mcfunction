execute unless score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_alive matches 1 run return 0
scoreboard players operation #lost_hp sgs_ctx = @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_maxhp
scoreboard players operation #lost_hp sgs_ctx -= @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hp
execute if score #lost_hp sgs_ctx matches ..0 run return 0
execute store result storage sanguosha:runtime heal.n int 1 run scoreboard players get #lost_hp sgs_ctx
execute as @e[type=minecraft:marker,tag=sgs.target,limit=1] run function sanguosha:deck/draw with storage sanguosha:runtime heal
