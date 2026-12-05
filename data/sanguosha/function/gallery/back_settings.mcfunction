execute unless entity @s[tag=ct.player] run return 0
scoreboard players operation #gallery_table sgs_ctx = @s ct_id
tag @a[tag=ct.settings_actor] remove ct.settings_actor
tag @s add ct.settings_actor
execute as @e[type=minecraft:marker,tag=ct.controller,scores={ct_state=0,ct_game=24}] if score @s ct_id = #gallery_table sgs_ctx at @s run function sanguosha:settings/open
tag @s remove ct.settings_actor
