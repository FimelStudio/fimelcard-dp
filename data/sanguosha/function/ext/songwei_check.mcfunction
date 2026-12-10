execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 0 run return 0
execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.kingdom{key:"wei"} run return 0
execute unless data storage sanguosha:runtime frame{jred:0} run return 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_role matches 1 if data entity @s data.sgs.hero.skills[{key:"songwei"}] unless score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_seat run function sanguosha:ext/songwei_offer
