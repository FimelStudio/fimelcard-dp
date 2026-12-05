scoreboard players add #next_order sgs_ctx 1
execute if score #next_order sgs_ctx >= @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_count run scoreboard players set #next_order sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_order = #next_order sgs_ctx run scoreboard players operation #next_seat sgs_ctx = @s sgs_seat
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_order = #next_order sgs_ctx run scoreboard players set #chosen sgs_ctx 1
