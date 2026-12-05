execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon{key:"spear"} run return 0
execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[1] run return 0
execute if data storage sanguosha:runtime frame{prompt_kind:"slash"} run scoreboard players set #can_respond sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"duel"} run scoreboard players set #can_respond sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"collateral_slash"} run scoreboard players set #can_respond sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"blade_slash"} run scoreboard players set #can_respond sgs_ctx 1
