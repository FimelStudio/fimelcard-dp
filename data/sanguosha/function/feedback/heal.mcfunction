scoreboard players operation #effect_seat sgs_ctx = @s sgs_seat
execute as @a[tag=sgs.audience] if score @s sgs_seat = #effect_seat sgs_ctx at @s run particle minecraft:heart ~ ~1.3 ~ 0.15 0.1 0.15 0 3 force

execute if score #heal_delta sgs_ctx matches 1.. run tellraw @a[tag=sgs.audience] [{text:"[三国杀] ",color:"gold"},{nbt:"data.sgs.name",entity:"@s",interpret:true},{text:" 回复了 ",color:"green"},{score:{name:"#heal_delta",objective:"sgs_ctx"},color:"green"},{text:" 点体力。",color:"green"}]
