function sanguosha:feedback/chat_type with storage sanguosha:runtime frame
# 原中文：["恢复生效。"]
data modify storage sanguosha:runtime chat_cancel_state set value {"translate":"fimel_card.game.24.sanguosha.feedback.trick_result.text_001","fallback":"恢复生效。",color:"green"}
# 原中文：["被无懈可击抵消。"]
execute if data storage sanguosha:runtime frame{cancelled:1} run data modify storage sanguosha:runtime chat_cancel_state set value {"translate":"fimel_card.game.24.sanguosha.feedback.trick_result.text_002","fallback":"被无懈可击抵消。",color:"gray"}
# 原中文：["[三国杀] "," 对 "," 的效果"]
tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.feedback.trick_result.text_003","fallback":"[三国杀] ",color:"gold"},{nbt:"chat_type",storage:"sanguosha:runtime",interpret:true},{"translate":"fimel_card.game.24.sanguosha.feedback.trick_result.text_004","fallback":" 对 ",color:"gray"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.target,limit=1]",interpret:true},{"translate":"fimel_card.game.24.sanguosha.feedback.trick_result.text_005","fallback":" 的效果",color:"gray"},{nbt:"chat_cancel_state",storage:"sanguosha:runtime",interpret:true}]
