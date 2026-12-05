scoreboard players set #checked sgs_ctx 0
$scoreboard players set #checked sgs_ctx $(checked)
execute if score #checked sgs_ctx >= @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_count run return run function sanguosha:trick/settle with storage sanguosha:runtime frame
scoreboard players set #holder sgs_ctx 0
$execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_order matches $(cursor) if data entity @s data.sgs.hand[{key:"nullification"}] run scoreboard players operation #holder sgs_ctx = @s sgs_seat
execute if score #holder sgs_ctx matches 1.. run return run function sanguosha:trick/ask with storage sanguosha:runtime frame
function sanguosha:trick/advance with storage sanguosha:runtime frame
