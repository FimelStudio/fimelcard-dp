function skull:player/audience
clear @a[tag=sk.audience] *[minecraft:custom_data~{skull:{menu:1b}}]
clear @a[tag=sk.audience] *[minecraft:custom_data~{skull:{head:1b}}]
execute store result storage skull:controls table int 1 run scoreboard players get @s sk_id
execute store result storage skull:controls epoch int 1 run scoreboard players get @s sk_epoch
scoreboard players operation #control_turn sk_ctx = @s sk_turn
execute if score @s sk_state matches 2..3 as @a[tag=sk.audience,scores={sk_pass=0}] if score @s sk_seat = #control_turn sk_ctx run function skull:player/bid_tool
execute if score @s sk_state matches 4 run function skull:player/heads
