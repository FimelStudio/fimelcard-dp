data modify storage sanguosha:runtime pending_damage set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue[0]
execute if data storage sanguosha:runtime pending_damage{fn:"sanguosha:damage/apply"} run data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue[0]
data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.source
data modify storage sanguosha:runtime frame.kind set value 8
data modify storage sanguosha:runtime frame.flags set value 1
data modify storage sanguosha:runtime frame.amount set value 2
data modify storage sanguosha:runtime frame.fn set value "sanguosha:combat/ice_pick"
function sanguosha:queue/copy
function sanguosha:combat/weapon_voice {key:"ice_sword"}
