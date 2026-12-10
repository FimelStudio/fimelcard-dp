function sanguosha:ext/wansha
execute unless score #rescue_allowed sgs_ctx matches 1 run return 0
execute if data entity @s data.sgs.hand[{key:"peach"}] run scoreboard players operation #rescuer sgs_ctx = @s sgs_seat
execute if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_seat if data entity @s data.sgs.hand[{key:"analeptic"}] run scoreboard players operation #rescuer sgs_ctx = @s sgs_seat
execute if score @s sgs_hero matches 23 unless score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn if data entity @s data.sgs.hand[{red:1}] run scoreboard players operation #rescuer sgs_ctx = @s sgs_seat
execute if score @s sgs_hero matches 23 unless score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn if data entity @s data.sgs.equipment.weapon{red:1} run scoreboard players operation #rescuer sgs_ctx = @s sgs_seat
execute if score @s sgs_hero matches 23 unless score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn if data entity @s data.sgs.equipment.armor{red:1} run scoreboard players operation #rescuer sgs_ctx = @s sgs_seat
execute if score @s sgs_hero matches 23 unless score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn if data entity @s data.sgs.equipment.offhorse{red:1} run scoreboard players operation #rescuer sgs_ctx = @s sgs_seat
execute if score @s sgs_hero matches 23 unless score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn if data entity @s data.sgs.equipment.defhorse{red:1} run scoreboard players operation #rescuer sgs_ctx = @s sgs_seat
