function sanguosha:history/response
data modify storage sanguosha:runtime chat_materials set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.last_play.cards
function sanguosha:feedback/chat_play
tellraw @a[tag=sgs.audience] [{text:"[三国杀] ",color:"gold"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.actor,limit=1]",interpret:true},{text:" 打出 ",color:"aqua"},{nbt:"chat_message",storage:"sanguosha:runtime",interpret:true}]
function sanguosha:audio/response with storage sanguosha:runtime response
