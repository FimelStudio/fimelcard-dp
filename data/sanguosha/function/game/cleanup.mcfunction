function sanguosha:system/context
function sanguosha:visual/clear
execute as @a[tag=sgs.audience] run function sanguosha:player/clear_state
execute as @e[type=minecraft:marker,tag=sgs.board] run kill @s
scoreboard players set @s sgs_state 0
data remove entity @s data.sgs
function cardtable:game/return_lobby
execute if score @s ct_game matches 24 at @s run function sanguosha:visual/lobby
