function sanguosha:feedback/chat_type with storage sanguosha:runtime frame
data modify storage sanguosha:runtime chat_cancel_state set value {text:"恢复生效。",color:"green"}
execute if data storage sanguosha:runtime frame{cancelled:1} run data modify storage sanguosha:runtime chat_cancel_state set value {text:"被无懈可击抵消。",color:"gray"}
tellraw @a[tag=sgs.audience] [{text:"[三国杀] ",color:"gold"},{nbt:"chat_type",storage:"sanguosha:runtime",interpret:true},{text:" 对 ",color:"gray"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.target,limit=1]",interpret:true},{text:" 的效果",color:"gray"},{nbt:"chat_cancel_state",storage:"sanguosha:runtime",interpret:true}]
