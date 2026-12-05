data modify storage sanguosha:runtime response.effective_kind set value 2
execute if data storage sanguosha:runtime response{key:"jink"} run scoreboard players set #eligible sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 7 if data storage sanguosha:runtime response{red:0,zone:"hand"} run scoreboard players set #eligible sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 12 if data storage sanguosha:runtime response{key:"slash",zone:"hand"} run scoreboard players set #eligible sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 12 if data storage sanguosha:runtime response{key:"fire_slash",zone:"hand"} run scoreboard players set #eligible sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 12 if data storage sanguosha:runtime response{key:"thunder_slash",zone:"hand"} run scoreboard players set #eligible sgs_ctx 1
