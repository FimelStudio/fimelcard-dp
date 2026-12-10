execute if data storage sanguosha:runtime mass{kind:11} if data entity @s data.sgs.hero.skills[{key:"huoshou"}] run return 0
execute if data storage sanguosha:runtime mass{kind:11} if data entity @s data.sgs.hero.skills[{key:"juxiang"}] run return 0
$scoreboard players set #mass_source sgs_ctx $(actor)
execute if score @s sgs_seat = #mass_source sgs_ctx if data storage sanguosha:runtime mass{kind:11} run return 0
execute if score @s sgs_seat = #mass_source sgs_ctx if data storage sanguosha:runtime mass{kind:12} run return 0
execute if data entity @s data.sgs.equipment.armor{key:"vine"} if data storage sanguosha:runtime mass{kind:11} run return 0
execute if data entity @s data.sgs.equipment.armor{key:"vine"} if data storage sanguosha:runtime mass{kind:12} run return 0
data modify storage sanguosha:runtime queued set from storage sanguosha:runtime mass
data modify storage sanguosha:runtime queued.fn set value "sanguosha:trick/start"
execute store result storage sanguosha:runtime queued.target int 1 run scoreboard players get @s sgs_seat
execute if data storage sanguosha:runtime mass{kind:11} run data modify storage sanguosha:runtime queued.effect set value "sanguosha:trick/savage_assault"
execute if data storage sanguosha:runtime mass{kind:12} run data modify storage sanguosha:runtime queued.effect set value "sanguosha:trick/archery_attack"
execute if data storage sanguosha:runtime mass{kind:13} run data modify storage sanguosha:runtime queued.effect set value "sanguosha:trick/god_salvation"
execute if data storage sanguosha:runtime mass{kind:14} run data modify storage sanguosha:runtime queued.effect set value "sanguosha:trick/amazing_grace"
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue prepend from storage sanguosha:runtime queued
