execute if score @s ct_paused matches 1 run return 0
execute unless entity @s[tag=sk.player,tag=ct.player] run return 0
$execute unless score @s sk_id matches $(table) run return 0
$execute unless score @s sk_seat matches $(owner) run return 0
execute unless score @s sk_id = @s ct_id run return 0
tag @e[tag=sk.head_table] remove sk.head_table
scoreboard players operation #head_table sk_ctx = @s sk_id
execute as @e[type=minecraft:marker,tag=sk.controller,scores={sk_state=4}] if score @s sk_id = #head_table sk_ctx run tag @s add sk.head_table
$execute unless entity @e[tag=sk.head_table,scores={sk_epoch=$(epoch),sk_lead=$(owner)},limit=1] run return 0
tag @a[tag=sk.actor] remove sk.actor
tag @s add sk.actor
scoreboard players operation #actor_seat sk_ctx = @s sk_seat
$scoreboard players set #choice sk_ctx $(target)
scoreboard players add #choice sk_ctx 40
execute as @e[tag=sk.head_table,limit=1] at @s run function skull:challenge/choose
execute as @e[tag=sk.head_table,scores={sk_state=1..7},limit=1] at @s run function skull:player/controls
tag @a[tag=sk.actor] remove sk.actor
