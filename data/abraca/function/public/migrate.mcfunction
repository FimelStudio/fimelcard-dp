data modify entity @s data.abraca.played set value []
scoreboard players operation #pub_table ab_ctx = @s ab_id
tag @e[tag=ab.public_controller] remove ab.public_controller
tag @s add ab.public_controller
execute as @e[type=minecraft:marker,tag=ab.played] if score @s ab_id = #pub_table ab_ctx run function abraca:public/migrate_one
tag @s remove ab.public_controller
