execute unless data entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.hero.key run return 0
data modify storage sanguosha:visual model set from entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.hero.key
function sanguosha:visual/hero_model with storage sanguosha:visual
