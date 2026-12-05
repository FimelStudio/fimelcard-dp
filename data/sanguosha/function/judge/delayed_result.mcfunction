$execute if data storage sanguosha:runtime frame{reason:"indulgence"} unless predicate {condition:"minecraft:value_check",value:$(jsuit),range:1} run scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_skipplay 1
$execute if data storage sanguosha:runtime frame{reason:"supply_shortage"} unless predicate {condition:"minecraft:value_check",value:$(jsuit),range:2} run scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_skipdraw 1
execute if data storage sanguosha:runtime frame{reason:"lightning"} run function sanguosha:judge/lightning with storage sanguosha:runtime frame
function sanguosha:system/dirty

execute if data storage sanguosha:runtime frame{reason:"indulgence"} if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_skipplay matches 1 run tellraw @a[tag=sgs.audience] [{text:"[三国杀] ",color:"gold"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.actor,limit=1]",interpret:true},{text:" 因乐不思蜀跳过本回合出牌阶段。",color:"yellow"}]

execute if data storage sanguosha:runtime frame{reason:"supply_shortage"} if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_skipdraw matches 1 run tellraw @a[tag=sgs.audience] [{text:"[三国杀] ",color:"gold"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.actor,limit=1]",interpret:true},{text:" 因兵粮寸断跳过本回合摸牌阶段。",color:"yellow"}]
