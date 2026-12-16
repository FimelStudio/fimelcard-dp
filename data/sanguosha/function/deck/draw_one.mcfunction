execute unless score @s sgs_alive matches 1 run return 0
function sanguosha:deck/refill
execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck[0] run return 0
data modify entity @s data.sgs.hand append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck[0]
data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck[0]
execute store result score #draw_left sgs_ctx run data get storage sanguosha:draw args.remaining
scoreboard players remove #draw_left sgs_ctx 1
execute store result storage sanguosha:draw args.remaining int 1 run scoreboard players get #draw_left sgs_ctx
function sanguosha:system/dirty
execute if score #draw_left sgs_ctx matches 1.. run function sanguosha:deck/draw_one
