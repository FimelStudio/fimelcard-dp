execute if score #market_left sgs_ctx matches ..0 run return 0
scoreboard players remove #market_left sgs_ctx 1
function sanguosha:deck/refill
execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck[0] run return 0
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.market append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck[0]
data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck[0]
function sanguosha:grace/reveal
