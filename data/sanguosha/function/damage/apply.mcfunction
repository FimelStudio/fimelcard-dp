execute unless score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_alive matches 1 run return 0
$scoreboard players set #damage sgs_ctx $(amount)
scoreboard players operation @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hp -= #damage sgs_ctx
function sanguosha:feedback/damage with storage sanguosha:runtime frame
data modify storage sanguosha:runtime frame.fn set value "sanguosha:damage/after"
function sanguosha:queue/copy
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hp matches ..0 run function sanguosha:dying/check with storage sanguosha:runtime frame
function sanguosha:system/bump
