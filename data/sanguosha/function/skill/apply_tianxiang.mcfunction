$execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue[{fn:"sanguosha:damage/apply",damage_id:$(damage_id)}] run return 0
function sanguosha:ext/cancel_damage with storage sanguosha:runtime frame
function sanguosha:skill/discard_selected
function sanguosha:feedback/skill {key:"tianxiang"}
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]
data modify storage sanguosha:runtime frame.targets set value []
data modify storage sanguosha:runtime frame.transferred set value true
data modify storage sanguosha:runtime frame.chain_damage set value 0
data modify storage sanguosha:runtime frame.ignore_armor set value 0
data modify storage sanguosha:runtime frame.fn set value "sanguosha:ext/tianxiang_draw"
function sanguosha:queue/copy
data modify storage sanguosha:runtime frame.fn set value "sanguosha:damage/start"
function sanguosha:queue/copy
