function sanguosha:feedback/judgment_start
function sanguosha:deck/refill
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.judgment set value {id:0,suit:-1,rank:0,red:0,label:"牌堆已空"}
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck[0] run data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.judgment set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck[0]
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck[0] run data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck[0]
data modify storage sanguosha:runtime frame.fn set value "sanguosha:judge/finish"
function sanguosha:queue/copy
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_hero matches 2 if data entity @s data.sgs.hand[0] run function sanguosha:judge/offer_guicai with storage sanguosha:runtime frame
function sanguosha:system/dirty
