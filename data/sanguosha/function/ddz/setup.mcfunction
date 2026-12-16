data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.ddz set value {start:0,step:0,bid:0,landlord:0}
execute store result entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.ddz.start int 1 run random value 0..2
data modify storage sanguosha:shuffle pool set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.hero_pool
function sanguosha:deck/shuffle
execute as @e[type=minecraft:marker,tag=sgs.board] run function sanguosha:ddz/candidates
# 原中文：["[三国杀] 斗地主：每人先查看3名备选武将，依次叫1／2／3分或不叫；最高叫分者为地主。叫3分立即确定，全部不叫则首位叫分者为地主。"]
tellraw @a[tag=sgs.audience] {"translate":"fimel_card.game.24.sanguosha.ddz.setup.text_001","fallback":"[三国杀] 斗地主：每人先查看3名备选武将，依次叫1／2／3分或不叫；最高叫分者为地主。叫3分立即确定，全部不叫则首位叫分者为地主。","color":"gold"}
function sanguosha:ddz/bid_next
