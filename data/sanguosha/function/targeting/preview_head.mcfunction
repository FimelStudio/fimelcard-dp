$execute unless score @s sgs_table matches $(table) run return 0
$execute unless score @s sgs_seat matches $(owner) run return 0
$execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_epoch matches $(epoch) run return 0
$execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat matches $(target) if score @s sgs_alive matches 1 run scoreboard players set #highlight sgs_ctx $(target)
