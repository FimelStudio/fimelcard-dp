# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute unless score @s gd_fastpass matches 0..1 run scoreboard players set @s gd_fastpass 1
execute unless score @s gd_auto matches 0..100 run function guandan:autopass/check
execute unless score @s gd_auto matches 1..100 run return 0
execute unless score @s gd_fastpass matches 1 run return 0
scoreboard players remove @s gd_auto 1
execute unless score @s gd_auto matches 0 run return 0
scoreboard players operation #actor gd_ctx = @s gd_turn
execute as @a[tag=gd.audience] if score @s gd_seat = #actor gd_ctx run dialog clear @s
function guandan:game/pass
return 1
