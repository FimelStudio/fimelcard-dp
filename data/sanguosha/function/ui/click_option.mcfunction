# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute unless score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need run return 0
scoreboard players operation #option sgs_ctx = #code sgs_ctx
scoreboard players remove #option sgs_ctx 500
execute store result storage sanguosha:ui picked.index int 1 run scoreboard players get #option sgs_ctx
function sanguosha:ui/option_submit with storage sanguosha:ui picked
