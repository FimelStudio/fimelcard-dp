scoreboard players set #opposite_gender sgs_ctx 0
execute if data entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.hero{gender:"male"} if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hero{gender:"female"} run scoreboard players set #opposite_gender sgs_ctx 1
execute if data entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.hero{gender:"female"} if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hero{gender:"male"} run scoreboard players set #opposite_gender sgs_ctx 1
execute unless score #opposite_gender sgs_ctx matches 1 run return 0
data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime offered.actor set from storage sanguosha:runtime frame.source
data modify storage sanguosha:runtime offered.skill set value "double_sword"
data modify storage sanguosha:runtime offered.fn set value "sanguosha:skill/offer"
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue prepend from storage sanguosha:runtime offered
