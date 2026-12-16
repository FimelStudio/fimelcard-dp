data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.yiji set value []
$execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[$(before)] run data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.yiji append from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[$(before)]
$scoreboard players set #yiji_next sgs_ctx $(before)
scoreboard players add #yiji_next sgs_ctx 1
execute store result storage sanguosha:runtime frame.before int 1 run scoreboard players get #yiji_next sgs_ctx
function sanguosha:skill/yiji_record_second with storage sanguosha:runtime frame
