execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 0 run scoreboard players set #selection_ok sgs_ctx 0
$execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.kingdom{key:"$(kingdom)"} run scoreboard players set #selection_ok sgs_ctx 0
execute unless score @e[type=minecraft:marker,tag=sgs.check_target,limit=1] sgs_role matches 1 run scoreboard players set #selection_ok sgs_ctx 0
$execute unless data entity @e[type=minecraft:marker,tag=sgs.check_target,limit=1] data.sgs.hero.skills[{key:"$(key)"}] run scoreboard players set #selection_ok sgs_ctx 0
