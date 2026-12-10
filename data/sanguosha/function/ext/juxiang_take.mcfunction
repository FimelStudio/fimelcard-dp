execute if score #juxiang_taken sgs_ctx matches 1 run return 0
$execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing[{id:$(id)}] run return 0
$data modify entity @s data.sgs.hand append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing[{id:$(id)}]
data remove entity @s data.sgs.hand[-1].savage_user
$data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing[{id:$(id)}]
scoreboard players set #juxiang_taken sgs_ctx 1
tellraw @a[tag=sgs.audience] [{text:"[三国杀] 巨象：",color:"gold"},{nbt:"data.sgs.name",entity:"@s",interpret:true},{text:" 获得结算结束的南蛮入侵。",color:"yellow"}]
function sanguosha:system/bump
