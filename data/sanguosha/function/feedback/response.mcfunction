function sanguosha:history/response
data modify storage sanguosha:runtime chat_materials set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.last_play.cards
function sanguosha:feedback/chat_play
# 原中文：["[三国杀] "," 打出 "]
tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.feedback.response.text_001","fallback":"[三国杀] ",color:"gold"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.actor,limit=1]",interpret:true},{"translate":"fimel_card.game.24.sanguosha.feedback.response.text_002","fallback":" 打出 ",color:"aqua"},{nbt:"chat_message",storage:"sanguosha:runtime",interpret:true}]
function sanguosha:audio/response with storage sanguosha:runtime response
