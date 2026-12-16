scoreboard players operation #hero_order sgs_ctx = #hero_start sgs_ctx
scoreboard players operation #hero_order sgs_ctx += #hero_offset sgs_ctx
scoreboard players operation #hero_order sgs_ctx %= @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_count
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_chosen matches 0 if score @s sgs_order = #hero_order sgs_ctx run scoreboard players operation #hero_seat sgs_ctx = @s sgs_seat
scoreboard players add #hero_offset sgs_ctx 1
