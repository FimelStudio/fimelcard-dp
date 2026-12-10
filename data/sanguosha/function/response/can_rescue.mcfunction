data modify storage sanguosha:runtime response.effective_kind set value 3
execute if data storage sanguosha:runtime response{key:"analeptic"} run data modify storage sanguosha:runtime response.effective_kind set value 4
execute if data storage sanguosha:runtime response{key:"peach"} run scoreboard players set #eligible sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_seat = @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_seat if data storage sanguosha:runtime response{key:"analeptic"} run scoreboard players set #eligible sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 23 unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn if data storage sanguosha:runtime response{red:1} run scoreboard players set #eligible sgs_ctx 1
execute as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:ext/wansha
execute unless score #rescue_allowed sgs_ctx matches 1 run scoreboard players set #eligible sgs_ctx 0
