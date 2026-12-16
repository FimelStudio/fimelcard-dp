data remove storage sanguosha:runtime taken
$execute if data storage sanguosha:runtime choice{zone:"hand"} run data modify storage sanguosha:runtime taken set from entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand[{id:$(id)}]
$execute if data storage sanguosha:runtime choice{zone:"judge"} run data modify storage sanguosha:runtime taken set from entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.judges[{id:$(id)}]
execute if data storage sanguosha:runtime choice{zone:"weapon"} run data modify storage sanguosha:runtime taken set from entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.weapon
execute if data storage sanguosha:runtime choice{zone:"armor"} run data modify storage sanguosha:runtime taken set from entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.armor
execute if data storage sanguosha:runtime choice{zone:"offhorse"} run data modify storage sanguosha:runtime taken set from entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.offhorse
execute if data storage sanguosha:runtime choice{zone:"defhorse"} run data modify storage sanguosha:runtime taken set from entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.defhorse
execute unless data storage sanguosha:runtime taken.id run return 0
data remove storage sanguosha:runtime taken.as_kind
data remove storage sanguosha:runtime taken.as_key
execute if data storage sanguosha:runtime frame{kind:9} run data modify entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.hand append from storage sanguosha:runtime taken
execute unless data storage sanguosha:runtime frame{kind:9} run data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard append from storage sanguosha:runtime taken
$execute if data storage sanguosha:runtime choice{zone:"hand"} run data remove entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand[{id:$(id)}]
execute if data storage sanguosha:runtime choice{zone:"hand"} as @e[type=minecraft:marker,tag=sgs.target,limit=1] run function sanguosha:hooks/hand_changed
$execute if data storage sanguosha:runtime choice{zone:"judge"} run data remove entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.judges[{id:$(id)}]
execute if data storage sanguosha:runtime choice{zone:"weapon"} as @e[type=minecraft:marker,tag=sgs.target,limit=1] run function sanguosha:equipment/remove {slot:"weapon",to:1}
execute if data storage sanguosha:runtime choice{zone:"armor"} as @e[type=minecraft:marker,tag=sgs.target,limit=1] run function sanguosha:equipment/remove {slot:"armor",to:1}
execute if data storage sanguosha:runtime choice{zone:"offhorse"} as @e[type=minecraft:marker,tag=sgs.target,limit=1] run function sanguosha:equipment/remove {slot:"offhorse",to:1}
execute if data storage sanguosha:runtime choice{zone:"defhorse"} as @e[type=minecraft:marker,tag=sgs.target,limit=1] run function sanguosha:equipment/remove {slot:"defhorse",to:1}
function sanguosha:feedback/zone_change
function sanguosha:system/bump
