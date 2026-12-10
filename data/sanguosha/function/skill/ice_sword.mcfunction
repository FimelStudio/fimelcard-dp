function sanguosha:ext/cancel_damage with storage sanguosha:runtime frame
data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.source
data modify storage sanguosha:runtime frame.kind set value 8
data modify storage sanguosha:runtime frame.flags set value 1
data modify storage sanguosha:runtime frame.amount set value 2
data modify storage sanguosha:runtime frame.fn set value "sanguosha:combat/ice_pick"
function sanguosha:queue/copy
function sanguosha:combat/weapon_voice {key:"ice_sword"}
