scoreboard players operation #viewer_seat sgs_ctx = @s sgs_seat
tag @e[tag=sgs.view_part] remove sgs.view_part
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat = #viewer_seat sgs_ctx run tag @s add sgs.view_part
execute store result score #hand_count sgs_ctx run data get entity @e[tag=sgs.view_part,limit=1] data.sgs.hand
execute unless score #hand_count sgs_ctx matches 10.. run return 0
scoreboard players set #hand_index sgs_ctx 8
scoreboard players set #hand_row sgs_ctx 0
scoreboard players set #hand_size sgs_ctx 40
scoreboard players set #hand_columns sgs_ctx 12
execute if score #hand_count sgs_ctx matches 21.. run scoreboard players set #hand_size sgs_ctx 32
execute if score #hand_count sgs_ctx matches 21.. run scoreboard players set #hand_columns sgs_ctx 16
execute if score #hand_count sgs_ctx matches 41.. run scoreboard players set #hand_size sgs_ctx 26
execute if score #hand_count sgs_ctx matches 41.. run scoreboard players set #hand_columns sgs_ctx 24
execute if score #hand_count sgs_ctx matches 81.. run scoreboard players set #hand_size sgs_ctx 22
execute if score #hand_count sgs_ctx matches 81.. run scoreboard players set #hand_columns sgs_ctx 38
function sanguosha:hud/overflow_row
