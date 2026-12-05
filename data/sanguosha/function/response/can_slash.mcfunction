data modify storage sanguosha:runtime response.effective_kind set value 1
execute if data storage sanguosha:runtime response{kind:5} run data modify storage sanguosha:runtime response.effective_kind set value 5
execute if data storage sanguosha:runtime response{kind:6} run data modify storage sanguosha:runtime response.effective_kind set value 6
execute if data storage sanguosha:runtime response{key:"slash"} run scoreboard players set #eligible sgs_ctx 1
execute if data storage sanguosha:runtime response{key:"fire_slash"} run scoreboard players set #eligible sgs_ctx 1
execute if data storage sanguosha:runtime response{key:"thunder_slash"} run scoreboard players set #eligible sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 9 if data storage sanguosha:runtime response{red:1} run scoreboard players set #eligible sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 12 if data storage sanguosha:runtime response{key:"jink",zone:"hand"} run scoreboard players set #eligible sgs_ctx 1
execute if score #eligible sgs_ctx matches 1 run data modify storage sanguosha:runtime response.as_slash set value 1
