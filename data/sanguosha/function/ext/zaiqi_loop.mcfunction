execute if score #reveal_left sgs_ctx matches ..0 run return 0
scoreboard players remove #reveal_left sgs_ctx 1
function sanguosha:deck/refill
execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck[0] run return 0
data modify storage sanguosha:runtime reveal set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck[0]
data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck[0]
function sanguosha:feedback/chat_card with storage sanguosha:runtime reveal
# 原中文：["[三国杀] 再起亮出："]
tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.ext.zaiqi_loop.text_001","fallback":"[三国杀] 再起亮出：",color:"gold"},{nbt:"chat_card",storage:"sanguosha:runtime",interpret:true}]
execute if data storage sanguosha:runtime reveal{suit:1} as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:health/heal {n:1}
execute if data storage sanguosha:runtime reveal{suit:1} run data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard append from storage sanguosha:runtime reveal
execute unless data storage sanguosha:runtime reveal{suit:1} run data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand append from storage sanguosha:runtime reveal
function sanguosha:ext/zaiqi_loop
function sanguosha:system/bump
