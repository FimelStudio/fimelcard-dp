data modify storage sanguosha:runtime ddz_role set value {text:"农民",color:"green"}
execute if score @s sgs_team matches 1 run data modify storage sanguosha:runtime ddz_role set value {text:"地主",color:"red"}
tellraw @a[tag=sgs.audience] [{text:"[斗地主] ",color:"gold"},{nbt:"data.sgs.name",entity:"@s",interpret:true},{text:" → ",color:"white"},{nbt:"ddz_role",storage:"sanguosha:runtime",interpret:true}]
