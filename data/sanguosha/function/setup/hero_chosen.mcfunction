$execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.hero_pool[{id:$(offered_card)}] run return 0
$data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.hero_pool[{id:$(offered_card)}]
$data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.hero_pool[{id:$(offered_card)}]
$scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero $(offered_card)
function sanguosha:setup/apply_hero
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 1 if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_count matches 6 unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_heromode matches 1 run return run function sanguosha:team/place_next
function sanguosha:setup/hero_next
