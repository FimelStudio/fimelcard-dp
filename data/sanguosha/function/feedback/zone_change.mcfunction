data modify storage sanguosha:runtime chat_zone set value {text:"装备区",color:"gray"}
execute if data storage sanguosha:runtime choice{zone:"hand"} run data modify storage sanguosha:runtime chat_zone.text set value "手牌区"
execute if data storage sanguosha:runtime choice{zone:"judge"} run data modify storage sanguosha:runtime chat_zone.text set value "判定区"
data modify storage sanguosha:runtime chat_zone_verb set value {text:"弃置",color:"yellow"}
execute if data storage sanguosha:runtime frame{kind:9} run data modify storage sanguosha:runtime chat_zone_verb.text set value "获得"
tellraw @a[tag=sgs.audience] [{text:"[三国杀] ",color:"gold"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.source,limit=1]",interpret:true},{text:" 从 ",color:"gray"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.target,limit=1]",interpret:true},{text:" 的",color:"gray"},{nbt:"chat_zone",storage:"sanguosha:runtime",interpret:true},{nbt:"chat_zone_verb",storage:"sanguosha:runtime",interpret:true},{text:"了一张牌。",color:"yellow"}]
