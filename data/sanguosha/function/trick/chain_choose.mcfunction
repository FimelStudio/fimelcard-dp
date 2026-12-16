execute unless entity @e[type=minecraft:marker,tag=sgs.target,limit=1] unless data storage sanguosha:runtime frame.targets[0] as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:deck/draw {n:1}
execute unless entity @e[type=minecraft:marker,tag=sgs.target,limit=1] unless data storage sanguosha:runtime frame.targets[0] run return 0
execute unless data storage sanguosha:runtime frame.targets[0] run function sanguosha:trick/chain_seed
data modify storage sanguosha:runtime frame.effect set value "sanguosha:trick/iron_chain"
data modify storage sanguosha:runtime chain_targets set from storage sanguosha:runtime frame.targets
data modify storage sanguosha:runtime chain_action set from storage sanguosha:runtime frame
function sanguosha:trick/chain_loop
