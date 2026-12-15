# 原中文：["装备区"]
data modify storage sanguosha:runtime chat_zone set value {"translate":"fimel_card.game.24.sanguosha.feedback.zone_change.text_001","fallback":"装备区",color:"gray"}
# 原中文：["手牌区"]
execute if data storage sanguosha:runtime choice{zone:"hand"} run function cardtable:i18n/clear_content {"source":"storage","target":"sanguosha:runtime","path":"chat_zone"}
execute if data storage sanguosha:runtime choice{zone:"hand"} run data modify storage sanguosha:runtime chat_zone merge value {"translate":"fimel_card.game.24.sanguosha.feedback.zone_change.text_007","fallback":"手牌区"}
# 原中文：["判定区"]
execute if data storage sanguosha:runtime choice{zone:"judge"} run function cardtable:i18n/clear_content {"source":"storage","target":"sanguosha:runtime","path":"chat_zone"}
execute if data storage sanguosha:runtime choice{zone:"judge"} run data modify storage sanguosha:runtime chat_zone merge value {"translate":"fimel_card.game.24.sanguosha.feedback.zone_change.text_008","fallback":"判定区"}
# 原中文：["弃置"]
data modify storage sanguosha:runtime chat_zone_verb set value {"translate":"fimel_card.game.24.sanguosha.feedback.zone_change.text_002","fallback":"弃置",color:"yellow"}
# 原中文：["获得"]
execute if data storage sanguosha:runtime frame{kind:9} run function cardtable:i18n/clear_content {"source":"storage","target":"sanguosha:runtime","path":"chat_zone_verb"}
execute if data storage sanguosha:runtime frame{kind:9} run data modify storage sanguosha:runtime chat_zone_verb merge value {"translate":"fimel_card.game.24.sanguosha.feedback.zone_change.text_009","fallback":"获得"}
# 原中文：["[三国杀] "," 从 "," 的","了一张牌。"]
tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.feedback.zone_change.text_003","fallback":"[三国杀] ",color:"gold"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.source,limit=1]",interpret:true},{"translate":"fimel_card.game.24.sanguosha.feedback.zone_change.text_004","fallback":" 从 ",color:"gray"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.target,limit=1]",interpret:true},{"translate":"fimel_card.game.24.sanguosha.feedback.zone_change.text_005","fallback":" 的",color:"gray"},{nbt:"chat_zone",storage:"sanguosha:runtime",interpret:true},{nbt:"chat_zone_verb",storage:"sanguosha:runtime",interpret:true},{"translate":"fimel_card.game.24.sanguosha.feedback.zone_change.text_006","fallback":"了一张牌。",color:"yellow"}]
