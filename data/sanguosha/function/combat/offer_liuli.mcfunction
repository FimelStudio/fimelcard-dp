scoreboard players set #redirect_candidates sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 unless score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_seat unless score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.source,limit=1] sgs_seat run scoreboard players add #redirect_candidates sgs_ctx 1
execute if score #redirect_candidates sgs_ctx matches 0 run return 0
execute unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand[0] unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.weapon.id unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.armor.id unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.offhorse.id unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.defhorse.id run return 0
data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime offered.actor set from storage sanguosha:runtime frame.target
data modify storage sanguosha:runtime offered.skill set value "liuli"
data modify storage sanguosha:runtime offered.fn set value "sanguosha:skill/offer"
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue prepend from storage sanguosha:runtime offered
