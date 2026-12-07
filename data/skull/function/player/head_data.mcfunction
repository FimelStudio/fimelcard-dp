execute if score #head_slot sk_ctx matches 9.. run return 0
execute at @s run function avalon:name/resolve
data modify storage skull:controls name set from storage avalon:name resolved
data modify storage skull:controls uuid set from entity @s UUID
execute store result storage skull:controls target int 1 run scoreboard players get @s sk_seat
execute store result storage skull:controls slot int 1 run scoreboard players get #head_slot sk_ctx
execute as @a[tag=sk.head_receiver,limit=1] run function skull:player/head_item with storage skull:controls
scoreboard players add #head_slot sk_ctx 1
