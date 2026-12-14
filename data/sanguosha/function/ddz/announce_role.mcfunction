# 原中文：["农民"]
data modify storage sanguosha:runtime ddz_role set value {"translate":"fimel_card.game.24.sanguosha.ddz.announce_role.text_001","fallback":"农民",color:"green"}
# 原中文：["地主"]
execute if score @s sgs_team matches 1 run data modify storage sanguosha:runtime ddz_role set value {"translate":"fimel_card.game.24.sanguosha.ddz.announce_role.text_002","fallback":"地主",color:"red"}
# 原中文：["[斗地主] "]
tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.ddz.announce_role.text_003","fallback":"[斗地主] ",color:"gold"},{nbt:"data.sgs.name",entity:"@s",interpret:true},{text:" → ",color:"white"},{nbt:"ddz_role",storage:"sanguosha:runtime",interpret:true}]
