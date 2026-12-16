scoreboard players operation #vis_table sgs_ctx = @e[type=minecraft:marker,tag=sgs.current,limit=1] ct_id
execute as @e[type=minecraft:marker,tag=sgs.current,limit=1] at @s if score @s ct_capacity matches 4 run function sanguosha:visual/c4
execute as @e[type=minecraft:marker,tag=sgs.current,limit=1] at @s if score @s ct_capacity matches 8 run function sanguosha:visual/c8
execute store result storage sanguosha:visual count int 1 run data get entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck
function sanguosha:visual/deck_text with storage sanguosha:visual
