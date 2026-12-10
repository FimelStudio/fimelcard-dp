scoreboard players set #eight sgs_ctx 8
scoreboard players operation #judge_order sgs_ctx = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn run scoreboard players operation #judge_order sgs_ctx = @s sgs_order
scoreboard players add #judge_order sgs_ctx 7
scoreboard players set #judge_left sgs_ctx 8
function sanguosha:ext/judge_reaction_loop
