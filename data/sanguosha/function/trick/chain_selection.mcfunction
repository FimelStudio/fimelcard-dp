data modify storage sanguosha:runtime frame.target set value 0
data modify storage sanguosha:runtime frame.targets set value []
function sanguosha:queue/context with storage sanguosha:runtime frame
function sanguosha:rules/validate with storage sanguosha:runtime frame
execute unless score #legal sgs_ctx matches 1 run return 0
data modify storage sanguosha:runtime frame.skill set value "iron_chain"
function sanguosha:skill/select with storage sanguosha:runtime frame
execute as @a[tag=sgs.audience] if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need at @s run function sanguosha:ui/open
