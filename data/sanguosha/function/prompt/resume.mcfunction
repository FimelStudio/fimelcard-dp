# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.suspended.p$(suspended) run return 0
$data modify storage sanguosha:runtime prompt set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.suspended.p$(suspended)
$data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.suspended.p$(suspended)
function sanguosha:prompt/open
