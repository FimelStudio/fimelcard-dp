function sanguosha:feedback/judgment_context
# 原中文：["[三国杀] "," 因 "," 开始判定。"]
tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.feedback.judgment_start.text_001","fallback":"[三国杀] ",color:"gold"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.actor,limit=1]",interpret:true},{"translate":"fimel_card.game.24.sanguosha.feedback.judgment_start.text_002","fallback":" 因 ",color:"gray"},{nbt:"judgment_reason",storage:"sanguosha:runtime",interpret:true},{"translate":"fimel_card.game.24.sanguosha.feedback.judgment_start.text_003","fallback":" 开始判定。",color:"gold"}]
