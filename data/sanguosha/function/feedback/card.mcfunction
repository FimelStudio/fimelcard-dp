function sanguosha:history/action
data modify storage sanguosha:runtime chat_materials set from entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.last_play.cards
function sanguosha:feedback/chat_play
tellraw @a[tag=sgs.audience] [{text:"[三国杀] ",color:"gold"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.source,limit=1]",interpret:true},{text:" 使用了 ",color:"yellow"},{nbt:"chat_message",storage:"sanguosha:runtime",interpret:true}]
execute if entity @e[type=minecraft:marker,tag=sgs.target,limit=1] run tellraw @a[tag=sgs.audience] [{text:"  目标：",color:"gray"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.target,limit=1]",interpret:true}]
function sanguosha:audio/card with storage sanguosha:runtime frame

function sanguosha:fx/card
