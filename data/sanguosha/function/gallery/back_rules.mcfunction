execute unless entity @s[tag=ct.player] run return 0
scoreboard players operation #gallery_table sgs_ctx = @s ct_id
tag @a[tag=ct.rules_actor] remove ct.rules_actor
tag @s add ct.rules_actor
execute as @e[type=minecraft:marker,tag=ct.controller,scores={ct_game=24}] if score @s ct_id = #gallery_table sgs_ctx at @s run function sanguosha:rules/show
tag @s remove ct.rules_actor
