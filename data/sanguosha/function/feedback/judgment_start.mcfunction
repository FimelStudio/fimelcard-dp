function sanguosha:feedback/judgment_context
tellraw @a[tag=sgs.audience] [{text:"[三国杀] ",color:"gold"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.actor,limit=1]",interpret:true},{text:" 因 ",color:"gray"},{nbt:"judgment_reason",storage:"sanguosha:runtime",interpret:true},{text:" 开始判定。",color:"gold"}]
