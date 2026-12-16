function sanguosha:ext/black_trick
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hero.skills[{key:"weimu"}] if score #black_trick sgs_ctx matches 1 run return 0
data modify storage sanguosha:runtime frame.effect_actor set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime frame.fn set value "sanguosha:trick/seek"
execute store result storage sanguosha:runtime frame.cursor int 1 run scoreboard players get @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_order
data modify storage sanguosha:runtime frame.checked set value 0
data modify storage sanguosha:runtime frame.cancelled set value 0
data remove storage sanguosha:runtime frame.counter_name
function sanguosha:queue/copy
execute if data storage sanguosha:runtime frame{kind:7} run function sanguosha:ext/jiang_duel
