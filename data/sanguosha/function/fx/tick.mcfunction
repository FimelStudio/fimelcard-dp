# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players operation #fx_table sgs_ctx = @e[type=minecraft:marker,tag=sgs.current,limit=1] ct_id
execute as @e[type=minecraft:marker,tag=sgs.flight] if score @s ct_id = #fx_table sgs_ctx at @s run function sanguosha:fx/step
