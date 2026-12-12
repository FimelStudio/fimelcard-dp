$scoreboard players set #bid_new sgs_ctx $(offered_card)
execute store result score #bid_high sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.ddz.bid
execute unless score #bid_new sgs_ctx matches 0..3 run return 0
execute if score #bid_new sgs_ctx matches 1.. if score #bid_new sgs_ctx <= #bid_high sgs_ctx run return run function sanguosha:ddz/bid_next
$execute if score #bid_new sgs_ctx matches 1.. run data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.ddz merge value {bid:$(offered_card),landlord:$(actor)}
$tellraw @a[tag=sgs.audience] [{text:"[斗地主] ",color:"gold"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.actor,limit=1]",interpret:true},{text:" 叫分：$(offered_card)（0为不叫）",color:"yellow"}]
execute if score #bid_new sgs_ctx matches 3 run return run function sanguosha:ddz/assign
execute store result score #bid_step sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.ddz.step
scoreboard players add #bid_step sgs_ctx 1
execute store result entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.ddz.step int 1 run scoreboard players get #bid_step sgs_ctx
function sanguosha:ddz/bid_next
