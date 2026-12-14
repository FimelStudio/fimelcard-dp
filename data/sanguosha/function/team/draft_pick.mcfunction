$execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.available[{id:$(offered_card)}] run return 0
$execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_draftteam matches 1 run data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.red append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.available[{id:$(offered_card)}]
$execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_draftteam matches 2 run data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.blue append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.available[{id:$(offered_card)}]
# 原中文：["[三国杀·选将] "," 选取 "]
$tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.team.draft_pick.text_001","fallback":"[三国杀·选将] ",color:"gold"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.actor,limit=1]",interpret:true},{"translate":"fimel_card.game.24.sanguosha.team.draft_pick.text_002","fallback":" 选取 ",color:"yellow"},{nbt:"data.sgs.draft.available[{id:$(offered_card)}].name",entity:"@e[type=minecraft:marker,tag=sgs.current,limit=1]"}]
$data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.available[{id:$(offered_card)}]
scoreboard players remove @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_draftleft 1
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_draftleft matches ..0 run function sanguosha:team/draft_switch
function sanguosha:team/draft_offer
