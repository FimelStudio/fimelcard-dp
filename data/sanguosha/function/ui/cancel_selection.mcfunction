# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players set @s sgs_cast 0
scoreboard players set @s sgs_pick 0
scoreboard players set @s sgs_aim 0
scoreboard players set @s sgs_headmode 0
data remove entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.pending
function sanguosha:input/sync
function sanguosha:ui/open
