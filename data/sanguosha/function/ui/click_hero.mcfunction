# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute unless score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need run return 0
scoreboard players operation #hero sgs_ctx = #code sgs_ctx
scoreboard players remove #hero sgs_ctx 700
execute store result storage sanguosha:ui picked.id int 1 run scoreboard players get #hero sgs_ctx
function sanguosha:ui/hero_submit with storage sanguosha:ui picked
