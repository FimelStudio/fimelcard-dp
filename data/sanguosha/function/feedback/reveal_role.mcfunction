# 原中文：["未知"]
data modify storage sanguosha:runtime revealed set value {"translate":"fimel_card.game.24.sanguosha.feedback.reveal_role.text_001","fallback":"未知",color:"yellow"}
# 原中文：["主公"]
execute if score @s sgs_role matches 1 run data modify storage sanguosha:runtime revealed set value {"translate":"fimel_card.game.24.sanguosha.feedback.reveal_role.text_002","fallback":"主公","color":"red"}
# 原中文：["忠臣"]
execute if score @s sgs_role matches 2 run data modify storage sanguosha:runtime revealed set value {"translate":"fimel_card.game.24.sanguosha.feedback.reveal_role.text_003","fallback":"忠臣","color":"yellow"}
# 原中文：["反贼"]
execute if score @s sgs_role matches 3 run data modify storage sanguosha:runtime revealed set value {"translate":"fimel_card.game.24.sanguosha.feedback.reveal_role.text_004","fallback":"反贼","color":"green"}
# 原中文：["内奸"]
execute if score @s sgs_role matches 4 run data modify storage sanguosha:runtime revealed set value {"translate":"fimel_card.game.24.sanguosha.feedback.reveal_role.text_005","fallback":"内奸","color":"blue"}
# 原中文：["红队"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 1..2 if score @s sgs_team matches 1 run data modify storage sanguosha:runtime revealed set value {"translate":"fimel_card.game.24.sanguosha.feedback.reveal_role.text_006","fallback":"红队","color":"red"}
# 原中文：["蓝队"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 1..2 if score @s sgs_team matches 2 run data modify storage sanguosha:runtime revealed set value {"translate":"fimel_card.game.24.sanguosha.feedback.reveal_role.text_007","fallback":"蓝队","color":"aqua"}
# 原中文：["地主"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 2 if score @s sgs_team matches 1 run data modify storage sanguosha:runtime revealed set value {"translate":"fimel_card.game.24.sanguosha.feedback.reveal_role.text_008","fallback":"地主","color":"red"}
# 原中文：["农民"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 2 if score @s sgs_team matches 2 run data modify storage sanguosha:runtime revealed set value {"translate":"fimel_card.game.24.sanguosha.feedback.reveal_role.text_009","fallback":"农民","color":"green"}
tellraw @a[tag=sgs.audience] [{nbt:"data.sgs.name",entity:"@s",interpret:true},{text:" · ",color:"white"},{nbt:"data.sgs.hero.name",entity:"@s",interpret:true,color:"white"},{text:" · ",color:"white"},{nbt:"revealed",storage:"sanguosha:runtime",interpret:true}]
