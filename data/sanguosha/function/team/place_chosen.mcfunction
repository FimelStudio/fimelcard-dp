$data modify storage sanguosha:runtime frame.actor set value $(place_seat)
function sanguosha:queue/context with storage sanguosha:runtime frame
$data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero set from storage sanguosha:catalog heroes[{id:$(offered_card)}]
$scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero $(offered_card)
$execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_team matches 1 run data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.red[{id:$(offered_card)}]
$execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_team matches 2 run data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.blue[{id:$(offered_card)}]
$data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.hero_pool[{id:$(offered_card)}]
function sanguosha:setup/apply_hero
function sanguosha:team/place_next
