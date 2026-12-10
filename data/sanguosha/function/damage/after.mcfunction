data modify storage sanguosha:runtime frame.fn set value "sanguosha:damage/chain"
function sanguosha:queue/copy
function sanguosha:ext/after_damage with storage sanguosha:runtime frame
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_alive matches 1 run function sanguosha:hooks/damaged with storage sanguosha:runtime frame
