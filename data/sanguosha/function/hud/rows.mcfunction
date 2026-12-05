execute if score #hud_offset sgs_ctx >= @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_count run return 0
scoreboard players operation #hud_order sgs_ctx = #viewer_order sgs_ctx
scoreboard players operation #hud_order sgs_ctx += #hud_offset sgs_ctx
scoreboard players operation #hud_order sgs_ctx %= @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_count
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_order = #hud_order sgs_ctx run function sanguosha:hud/row
scoreboard players add #hud_offset sgs_ctx 1
function sanguosha:hud/rows
