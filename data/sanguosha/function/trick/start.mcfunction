data modify storage sanguosha:runtime frame.effect_actor set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime frame.fn set value "sanguosha:trick/seek"
execute store result storage sanguosha:runtime frame.cursor int 1 run scoreboard players get @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_order
data modify storage sanguosha:runtime frame.checked set value 0
data modify storage sanguosha:runtime frame.cancelled set value 0
data remove storage sanguosha:runtime frame.counter_name
function sanguosha:queue/copy
