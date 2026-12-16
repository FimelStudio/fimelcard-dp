$scoreboard players set #help_cursor sgs_ctx $(help_cursor)
execute if score #help_cursor sgs_ctx >= @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_count run return 0
scoreboard players set #helper sgs_ctx 0
$execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_order matches $(help_cursor) unless score @s sgs_seat matches $(lord) if data entity @s data.sgs.kingdom{key:"$(help_kingdom)"} run scoreboard players operation #helper sgs_ctx = @s sgs_seat
execute if score #helper sgs_ctx matches 1.. run return run function sanguosha:lord/ask with storage sanguosha:runtime frame
function sanguosha:lord/advance with storage sanguosha:runtime frame
