scoreboard players operation #effect_seat sgs_ctx = @s sgs_seat
execute as @a[tag=sgs.audience] if score @s sgs_seat = #effect_seat sgs_ctx at @s run particle minecraft:heart ~ ~1.3 ~ 0.15 0.1 0.15 0 3 force
# 原中文：["[三国杀] "," 回复了 "," 点体力。"]
execute if score #heal_delta sgs_ctx matches 1.. run tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.feedback.heal.text_001","fallback":"[三国杀] ",color:"gold"},{nbt:"data.sgs.name",entity:"@s",interpret:true},{"translate":"fimel_card.game.24.sanguosha.feedback.heal.text_002","fallback":" 回复了 ",color:"green"},{score:{name:"#heal_delta",objective:"sgs_ctx"},color:"green"},{"translate":"fimel_card.game.24.sanguosha.feedback.heal.text_003","fallback":" 点体力。",color:"green"}]
