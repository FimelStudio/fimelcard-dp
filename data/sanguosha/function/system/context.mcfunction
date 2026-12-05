scoreboard players operation #table sgs_ctx = @s ct_id
tag @e[tag=sgs.current] remove sgs.current
tag @e[type=minecraft:marker,tag=sgs.board] remove sgs.board
tag @a[tag=sgs.audience] remove sgs.audience
tag @s add sgs.current
execute as @e[type=minecraft:marker,tag=sgs.part] if score @s ct_id = #table sgs_ctx run tag @s add sgs.board
execute as @a[tag=sgs.player,tag=ct.player] if score @s sgs_table = #table sgs_ctx if score @s ct_id = #table sgs_ctx run tag @s add sgs.audience
