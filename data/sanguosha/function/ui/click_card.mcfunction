# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players operation #id sgs_ctx = #code sgs_ctx
scoreboard players remove #id sgs_ctx 100
data modify storage sanguosha:input dropped set value {id:0,zone:"hand"}
execute store result storage sanguosha:input dropped.id int 1 run scoreboard players get #id sgs_ctx
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 run return run function sanguosha:ui/prompt_card with storage sanguosha:input dropped
scoreboard players operation @s sgs_selected = #id sgs_ctx
function sanguosha:ui/open
