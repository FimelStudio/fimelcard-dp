data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]
function sanguosha:queue/context with storage sanguosha:runtime frame
scoreboard players operation #fill sgs_ctx = @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_maxhp
execute if score #fill sgs_ctx matches 6.. run scoreboard players set #fill sgs_ctx 5
execute store result score #cards sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand
scoreboard players operation #fill sgs_ctx -= #cards sgs_ctx
execute store result storage sanguosha:runtime heal.n int 1 run scoreboard players get #fill sgs_ctx
execute if score #fill sgs_ctx matches 1.. as @e[type=minecraft:marker,tag=sgs.target,limit=1] run function sanguosha:deck/draw with storage sanguosha:runtime heal
function sanguosha:feedback/skill {key:"jieming"}
