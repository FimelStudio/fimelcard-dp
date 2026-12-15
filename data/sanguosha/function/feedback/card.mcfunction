function sanguosha:history/action
data modify storage sanguosha:runtime chat_materials set from entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.last_play.cards
function sanguosha:feedback/chat_play
# 原中文：["[三国杀] "," 使用了 "]
tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.feedback.card.text_001","fallback":"[三国杀] ",color:"gold"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.source,limit=1]",interpret:true},{"translate":"fimel_card.game.24.sanguosha.feedback.card.text_002","fallback":" 使用了 ",color:"yellow"},{nbt:"chat_message",storage:"sanguosha:runtime",interpret:true}]
# 原中文：["  目标："]
execute if entity @e[type=minecraft:marker,tag=sgs.target,limit=1] run tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.feedback.card.text_003","fallback":"  目标：",color:"gray"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.target,limit=1]",interpret:true}]
function sanguosha:audio/card with storage sanguosha:runtime frame
function sanguosha:fx/card
