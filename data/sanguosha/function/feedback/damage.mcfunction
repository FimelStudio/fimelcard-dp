# 原中文：["[三国杀] "," 受到 $(amount) 点伤害"]
$tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.feedback.damage.text_001","fallback":"[三国杀] ",color:"gold"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.target,limit=1]",interpret:true},{"translate":"fimel_card.game.24.sanguosha.feedback.damage.text_002","fallback":" 受到 %1$s 点伤害","with":[{"translate":"$(amount)","fallback":"$(amount)"}],color:"red"}]
scoreboard players operation #effect_seat sgs_ctx = @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_seat
execute as @a[tag=sgs.audience] if score @s sgs_seat = #effect_seat sgs_ctx at @s run function sanguosha:feedback/hurt_player
data modify storage sanguosha:fx damage set from storage sanguosha:runtime frame
# 原中文：["受到伤害"]
data modify storage sanguosha:fx subtitle set value {"translate":"fimel_card.game.24.sanguosha.feedback.damage.text_003","fallback":"受到伤害",color:"red"}
execute as @a[tag=sgs.audience] if score @s sgs_seat = #effect_seat sgs_ctx at @s run function sanguosha:feedback/element_damage with storage sanguosha:fx damage
