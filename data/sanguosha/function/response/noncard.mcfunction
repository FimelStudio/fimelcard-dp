execute if data storage sanguosha:runtime frame{prompt_kind:"jink",ignore_armor:0} unless data storage sanguosha:runtime frame{diagram_used:1} if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.armor{key:"eight_diagram"} run scoreboard players set #can_respond sgs_ctx 1
execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 0 run return 0
execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_role matches 1 run return 0
execute if data storage sanguosha:runtime frame{lord_used:1} run return 0
data remove storage sanguosha:response kingdom
execute if data storage sanguosha:runtime frame{prompt_kind:"jink"} if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 1 run data modify storage sanguosha:response kingdom set value "wei"
execute if data storage sanguosha:runtime frame{prompt_kind:"slash"} if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 8 run data modify storage sanguosha:response kingdom set value "shu"
execute if data storage sanguosha:runtime frame{prompt_kind:"duel"} if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 8 run data modify storage sanguosha:response kingdom set value "shu"
execute unless data storage sanguosha:response kingdom run return 0
data modify storage sanguosha:response parent set from storage sanguosha:runtime frame
execute store result score #response_owner sgs_ctx run scoreboard players get @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_seat
scoreboard players set #collect_response sgs_ctx 0
scoreboard players operation #own_response sgs_ctx = #can_respond sgs_ctx
scoreboard players set #can_respond sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 unless score @s sgs_seat = #response_owner sgs_ctx run function sanguosha:response/helper_candidate with storage sanguosha:response
scoreboard players operation #lord_available sgs_ctx = #can_respond sgs_ctx
scoreboard players operation #can_respond sgs_ctx > #own_response sgs_ctx
data modify storage sanguosha:runtime frame set from storage sanguosha:response parent
function sanguosha:queue/context with storage sanguosha:runtime frame
