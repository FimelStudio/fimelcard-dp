function sanguosha:feedback/judgment_context
# 原中文：["[三国杀] 判定结果："]
tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.feedback.judgment_result.text_001","fallback":"[三国杀] 判定结果：",color:"gold"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.actor,limit=1]",interpret:true},{text:" · ",color:"gray"},{nbt:"judgment_reason",storage:"sanguosha:runtime",interpret:true},{text:" → ",color:"gray"},{nbt:"chat_card",storage:"sanguosha:runtime",interpret:true}]
