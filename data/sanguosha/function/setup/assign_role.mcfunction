execute store result score @s sgs_role run data get storage sanguosha:shuffle output[0]
data remove storage sanguosha:shuffle output[0]
execute if score @s sgs_role matches 1 run scoreboard players operation @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn = @s sgs_seat
function sanguosha:setup/announce_role
