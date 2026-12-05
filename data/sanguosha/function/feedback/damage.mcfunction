$tellraw @a[tag=sgs.audience] [{text:"[三国杀] ",color:"gold"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.target,limit=1]",interpret:true},{text:" 受到 $(amount) 点伤害",color:"red"}]
scoreboard players operation #effect_seat sgs_ctx = @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_seat
execute as @a[tag=sgs.audience] if score @s sgs_seat = #effect_seat sgs_ctx at @s run function sanguosha:feedback/hurt_player

data modify storage sanguosha:fx damage set from storage sanguosha:runtime frame
data modify storage sanguosha:fx subtitle set value {text:"受到伤害",color:"red"}
execute as @a[tag=sgs.audience] if score @s sgs_seat = #effect_seat sgs_ctx at @s run function sanguosha:feedback/element_damage with storage sanguosha:fx damage
