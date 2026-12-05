scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_unit_team 1
execute if data storage sanguosha:runtime frame{offered_card:2} run scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_unit_team 2
scoreboard players operation #unit_team sgs_ctx = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_unit_team
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_team = #unit_team sgs_ctx if score @s sgs_leader matches 1 run scoreboard players operation @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn = @s sgs_seat
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.unit_remaining set value []
function sanguosha:setup/deal
