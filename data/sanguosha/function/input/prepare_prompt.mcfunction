# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function sanguosha:response/available
execute if score #response_known sgs_ctx matches 1 if score #can_respond sgs_ctx matches 0 run return run function sanguosha:response/unavailable
function sanguosha:ui/open
