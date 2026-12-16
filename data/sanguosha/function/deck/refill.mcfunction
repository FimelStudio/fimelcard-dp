execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck[0] run return 1
execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard[0] run return 0
data modify storage sanguosha:shuffle pool set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard set value []
function sanguosha:deck/shuffle
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck set from storage sanguosha:shuffle output
# 原中文：["[三国杀] 牌堆耗尽，已将弃牌堆重新洗入。"]
tellraw @a[tag=sgs.audience] {"translate":"fimel_card.game.24.sanguosha.deck.refill.text_001","fallback":"[三国杀] 牌堆耗尽，已将弃牌堆重新洗入。","color":"gray"}
