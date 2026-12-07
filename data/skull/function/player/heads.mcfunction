execute store result storage skull:io flip.seat int 1 run scoreboard players get @s sk_lead
scoreboard players set #own sk_ctx 0
function skull:challenge/check_own with storage skull:io flip
execute if score #own sk_ctx matches 1 run return 0
tag @e[tag=sk.head_table] remove sk.head_table
tag @s add sk.head_table
tag @a[tag=sk.head_receiver] remove sk.head_receiver
scoreboard players operation #head_owner sk_ctx = @s sk_lead
execute as @a[tag=sk.audience] if score @s sk_seat = #head_owner sk_ctx run tag @s add sk.head_receiver
execute store result storage skull:controls owner int 1 run scoreboard players get @s sk_lead
scoreboard players set #head_slot sk_ctx 4
execute if data entity @s data.skull.seats.s1.stack[-1] as @a[tag=sk.audience,scores={sk_seat=1}] unless score @s sk_seat = #head_owner sk_ctx run function skull:player/head_data
execute if data entity @s data.skull.seats.s2.stack[-1] as @a[tag=sk.audience,scores={sk_seat=2}] unless score @s sk_seat = #head_owner sk_ctx run function skull:player/head_data
execute if data entity @s data.skull.seats.s3.stack[-1] as @a[tag=sk.audience,scores={sk_seat=3}] unless score @s sk_seat = #head_owner sk_ctx run function skull:player/head_data
execute if data entity @s data.skull.seats.s4.stack[-1] as @a[tag=sk.audience,scores={sk_seat=4}] unless score @s sk_seat = #head_owner sk_ctx run function skull:player/head_data
execute if data entity @s data.skull.seats.s5.stack[-1] as @a[tag=sk.audience,scores={sk_seat=5}] unless score @s sk_seat = #head_owner sk_ctx run function skull:player/head_data
execute if data entity @s data.skull.seats.s6.stack[-1] as @a[tag=sk.audience,scores={sk_seat=6}] unless score @s sk_seat = #head_owner sk_ctx run function skull:player/head_data
execute if data entity @s data.skull.seats.s7.stack[-1] as @a[tag=sk.audience,scores={sk_seat=7}] unless score @s sk_seat = #head_owner sk_ctx run function skull:player/head_data
execute if data entity @s data.skull.seats.s8.stack[-1] as @a[tag=sk.audience,scores={sk_seat=8}] unless score @s sk_seat = #head_owner sk_ctx run function skull:player/head_data
tag @a[tag=sk.head_receiver] remove sk.head_receiver
