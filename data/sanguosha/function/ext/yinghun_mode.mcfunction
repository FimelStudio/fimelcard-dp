data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.target
function sanguosha:queue/context with storage sanguosha:runtime frame
data modify storage sanguosha:runtime frame.need set value 1
execute if data storage sanguosha:runtime frame{offered_card:0} run function sanguosha:skill/draw_amount with storage sanguosha:runtime frame
execute unless data storage sanguosha:runtime frame{offered_card:0} as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:deck/draw {n:1}
execute unless data storage sanguosha:runtime frame{offered_card:0} run data modify storage sanguosha:runtime frame.need set from storage sanguosha:runtime frame.amount
data modify storage sanguosha:runtime frame.skill set value "yinghun_discard_many"
function sanguosha:skill/select with storage sanguosha:runtime frame
