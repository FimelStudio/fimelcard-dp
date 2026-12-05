execute if score #gx_left sgs_ctx matches ..0 run return 0
scoreboard players remove #gx_left sgs_ctx 1
function sanguosha:deck/refill
execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck[0] run return 0
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.remaining append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck[0]
data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck[0]
function sanguosha:skill/guanxing_draw
