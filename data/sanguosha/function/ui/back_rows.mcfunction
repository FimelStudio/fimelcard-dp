# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players set #back_slice sgs_ctx 0
function sanguosha:ui/back_slices
scoreboard players add #back_row sgs_ctx 8
execute store result score #back_total sgs_ctx run data get storage sanguosha:ui back_options
execute if score #back_row sgs_ctx < #back_total sgs_ctx run function sanguosha:ui/back_rows
