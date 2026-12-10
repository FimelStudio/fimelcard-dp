scoreboard players add @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_seq 1
execute store result storage sanguosha:runtime frame.damage_id int 1 run scoreboard players get @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_seq
function sanguosha:ext/damage_distance
execute unless score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_alive matches 1 run return 0
$scoreboard players set #damage sgs_ctx $(amount)
$scoreboard players set #ignore_armor sgs_ctx $(ignore_armor)
$scoreboard players set #chain_damage sgs_ctx $(chain_damage)
execute if score #chain_damage sgs_ctx matches 0 unless data storage sanguosha:runtime frame{transferred:1b} if score @e[type=minecraft:marker,tag=sgs.source,limit=1] sgs_luoyi matches 1 if data storage sanguosha:runtime frame{kind:1} run scoreboard players add #damage sgs_ctx 1
execute if score #chain_damage sgs_ctx matches 0 unless data storage sanguosha:runtime frame{transferred:1b} if score @e[type=minecraft:marker,tag=sgs.source,limit=1] sgs_luoyi matches 1 if data storage sanguosha:runtime frame{kind:5} run scoreboard players add #damage sgs_ctx 1
execute if score #chain_damage sgs_ctx matches 0 unless data storage sanguosha:runtime frame{transferred:1b} if score @e[type=minecraft:marker,tag=sgs.source,limit=1] sgs_luoyi matches 1 if data storage sanguosha:runtime frame{kind:6} run scoreboard players add #damage sgs_ctx 1
execute if score #chain_damage sgs_ctx matches 0 unless data storage sanguosha:runtime frame{transferred:1b} if score @e[type=minecraft:marker,tag=sgs.source,limit=1] sgs_luoyi matches 1 if data storage sanguosha:runtime frame{kind:7} run scoreboard players add #damage sgs_ctx 1
execute if score #chain_damage sgs_ctx matches 0 unless data storage sanguosha:runtime frame{transferred:1b} unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand[0] if data entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.equipment.weapon{key:"guding_blade"} if data storage sanguosha:runtime frame{prompt_kind:"jink"} run scoreboard players add #damage sgs_ctx 1
execute if score #ignore_armor sgs_ctx matches 0 if data storage sanguosha:runtime frame{element:"fire"} if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.armor{key:"vine"} run scoreboard players add #damage sgs_ctx 1
execute if score #ignore_armor sgs_ctx matches 0 if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.armor{key:"silver_lion"} if score #damage sgs_ctx matches 2.. run scoreboard players set #damage sgs_ctx 1
execute if score #damage sgs_ctx matches ..0 run return 0
execute store result storage sanguosha:runtime frame.amount int 1 run scoreboard players get #damage sgs_ctx
data modify storage sanguosha:runtime frame.fn set value "sanguosha:damage/apply"
function sanguosha:queue/copy
function sanguosha:hooks/before_damage with storage sanguosha:runtime frame
