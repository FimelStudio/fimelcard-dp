$execute if data storage sanguosha:runtime seen_cards[{id:$(id)}] run scoreboard players set #selection_ok sgs_ctx 0
$data modify storage sanguosha:runtime seen_cards append value {id:$(id)}
$execute if data storage sanguosha:runtime cost{zone:"hand"} unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[{id:$(id)}] run scoreboard players set #selection_ok sgs_ctx 0
$execute unless data storage sanguosha:runtime cost{zone:"hand"} unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.$(zone){id:$(id)} run scoreboard players set #selection_ok sgs_ctx 0
execute unless data storage sanguosha:runtime cost{zone:"hand"} if data storage sanguosha:runtime frame.spec{equipment:0} run scoreboard players set #selection_ok sgs_ctx 0
execute if data storage sanguosha:runtime frame{skill:"axe_cost"} if data storage sanguosha:runtime cost{zone:"weapon"} run scoreboard players set #selection_ok sgs_ctx 0
$execute if data storage sanguosha:runtime frame{skill:"yiji"} unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.yiji[{id:$(id)}] run scoreboard players set #selection_ok sgs_ctx 0
function sanguosha:ext/check_card with storage sanguosha:runtime cost
