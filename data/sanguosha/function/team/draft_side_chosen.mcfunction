scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_draftteam 1
execute if data storage sanguosha:runtime frame{offered_card:2} run scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_draftteam 2
data modify storage sanguosha:shuffle pool set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.hero_pool
function sanguosha:deck/shuffle
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.available append from storage sanguosha:shuffle output[0]
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.available append from storage sanguosha:shuffle output[1]
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.available append from storage sanguosha:shuffle output[2]
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.available append from storage sanguosha:shuffle output[3]
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.available append from storage sanguosha:shuffle output[4]
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.available append from storage sanguosha:shuffle output[5]
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.available append from storage sanguosha:shuffle output[6]
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.available append from storage sanguosha:shuffle output[7]
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.available append from storage sanguosha:shuffle output[8]
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.available append from storage sanguosha:shuffle output[9]
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.available append from storage sanguosha:shuffle output[10]
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.available append from storage sanguosha:shuffle output[11]
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.available append from storage sanguosha:shuffle output[12]
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.available append from storage sanguosha:shuffle output[13]
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.available append from storage sanguosha:shuffle output[14]
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.available append from storage sanguosha:shuffle output[15]
function sanguosha:team/draft_offer
