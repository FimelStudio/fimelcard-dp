execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hp matches 1.. run return run scoreboard players set @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_dying 0
$scoreboard players set #checked sgs_ctx $(checked)
execute if score #checked sgs_ctx >= @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_count run return run function sanguosha:death/resolve with storage sanguosha:runtime frame
scoreboard players set #rescuer sgs_ctx 0
$execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_order matches $(cursor) run function sanguosha:dying/candidate
execute if score #rescuer sgs_ctx matches 1.. run return run function sanguosha:dying/ask with storage sanguosha:runtime frame
function sanguosha:dying/advance with storage sanguosha:runtime frame
