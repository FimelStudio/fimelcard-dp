data modify storage sanguosha:runtime revealed set value {text:"未知",color:"yellow"}
execute if score @s sgs_role matches 1 run data modify storage sanguosha:runtime revealed set value {"text":"主公","color":"red"}
execute if score @s sgs_role matches 2 run data modify storage sanguosha:runtime revealed set value {"text":"忠臣","color":"yellow"}
execute if score @s sgs_role matches 3 run data modify storage sanguosha:runtime revealed set value {"text":"反贼","color":"green"}
execute if score @s sgs_role matches 4 run data modify storage sanguosha:runtime revealed set value {"text":"内奸","color":"blue"}
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 1..2 if score @s sgs_team matches 1 run data modify storage sanguosha:runtime revealed set value {"text":"红队","color":"red"}
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 1..2 if score @s sgs_team matches 2 run data modify storage sanguosha:runtime revealed set value {"text":"蓝队","color":"aqua"}
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 2 if score @s sgs_team matches 1 run data modify storage sanguosha:runtime revealed set value {"text":"地主","color":"red"}
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 2 if score @s sgs_team matches 2 run data modify storage sanguosha:runtime revealed set value {"text":"农民","color":"green"}
tellraw @a[tag=sgs.audience] [{nbt:"data.sgs.name",entity:"@s",interpret:true},{text:" · ",color:"white"},{nbt:"data.sgs.hero.name",entity:"@s",interpret:true,color:"white"},{text:" · ",color:"white"},{nbt:"revealed",storage:"sanguosha:runtime",interpret:true}]
