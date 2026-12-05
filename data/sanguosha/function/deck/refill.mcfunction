execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck[0] run return 1
execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard[0] run return 0
data modify storage sanguosha:shuffle pool set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard set value []
function sanguosha:deck/shuffle
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck set from storage sanguosha:shuffle output
tellraw @a[tag=sgs.audience] {"text":"[三国杀] 牌堆耗尽，已将弃牌堆重新洗入。","color":"gray"}
