# A pass can be tactical. Store only soft evidence, never legal constraints.
execute unless score @e[tag=dd.current,limit=1] dd_type matches 1 run return 0
execute unless score @s dd_seat = @e[tag=dd.current,limit=1] dd_lord unless score @e[tag=dd.current,limit=1] dd_last = @e[tag=dd.current,limit=1] dd_lord run return 0
execute unless score @s dd_ai_pass matches 1.. run scoreboard players operation @s dd_ai_pass = @e[tag=dd.current,limit=1] dd_high
scoreboard players operation @s dd_ai_pass < @e[tag=dd.current,limit=1] dd_high
