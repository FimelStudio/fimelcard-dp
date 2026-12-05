# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function sanguosha:prompt/close
scoreboard players add @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_seq 1
execute store result storage sanguosha:runtime suspension.suspended int 1 run scoreboard players get @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_seq
function sanguosha:prompt/save_suspend with storage sanguosha:runtime suspension
data modify storage sanguosha:runtime prompt.suspended set from storage sanguosha:runtime suspension.suspended
