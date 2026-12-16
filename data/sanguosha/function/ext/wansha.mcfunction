scoreboard players set #rescue_allowed sgs_ctx 1
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn if data entity @s data.sgs.hero.skills[{key:"wansha"}] run scoreboard players set #rescue_allowed sgs_ctx 0
execute if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn run scoreboard players set #rescue_allowed sgs_ctx 1
execute if score @s sgs_dying matches 1 run scoreboard players set #rescue_allowed sgs_ctx 1
