execute store result score #bid_landlord sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.ddz.landlord
execute store result score #bid_order sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.ddz.start
execute if score #bid_landlord sgs_ctx matches 0 as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_order = #bid_order sgs_ctx run scoreboard players operation #bid_landlord sgs_ctx = @s sgs_seat
execute store result entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.ddz.landlord int 1 run scoreboard players get #bid_landlord sgs_ctx
scoreboard players operation @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn = #bid_landlord sgs_ctx
execute as @e[type=minecraft:marker,tag=sgs.board] run scoreboard players set @s sgs_role 3
execute as @e[type=minecraft:marker,tag=sgs.board] run scoreboard players set @s sgs_team 2
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat = #bid_landlord sgs_ctx run scoreboard players set @s sgs_role 1
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat = #bid_landlord sgs_ctx run scoreboard players set @s sgs_team 1
data modify storage sanguosha:shuffle pool set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.hero_pool
execute as @e[type=minecraft:marker,tag=sgs.board] run function sanguosha:ddz/remove_candidates
function sanguosha:deck/shuffle
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_team matches 1 run function sanguosha:ddz/extra_candidates
execute as @e[type=minecraft:marker,tag=sgs.board] run function sanguosha:ddz/announce_role
function sanguosha:setup/hero_next
