$execute unless data entity @s data.sgs.kingdom{key:"$(kingdom)"} run return 0
tag @e[type=minecraft:marker,tag=sgs.actor,limit=1] remove sgs.actor
tag @s add sgs.actor
function sanguosha:response/scan_part
execute if data storage sanguosha:runtime frame{prompt_kind:"jink"} if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.armor{key:"eight_diagram"} run scoreboard players set #can_respond sgs_ctx 1
