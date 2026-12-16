# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function sanguosha:prompt/close
data modify storage sanguosha:runtime frame set from storage sanguosha:runtime prompt
function sanguosha:queue/context with storage sanguosha:runtime frame
function sanguosha:prompt/accepted with storage sanguosha:runtime prompt
