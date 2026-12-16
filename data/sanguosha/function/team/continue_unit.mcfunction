execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.unit_remaining[0] run return run function sanguosha:team/change_team
execute store result score #unit_next sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.unit_remaining[0]
data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.unit_remaining[0]
scoreboard players set #unit_valid sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat = #unit_next sgs_ctx if score @s sgs_alive matches 1 if score @s sgs_acted matches 0 run scoreboard players set #unit_valid sgs_ctx 1
execute unless score #unit_valid sgs_ctx matches 1 run return run function sanguosha:team/continue_unit
function sanguosha:team/enqueue_turn
