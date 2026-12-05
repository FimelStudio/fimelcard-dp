# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.suspended.p$(suspended) set from storage sanguosha:runtime prompt
$function sanguosha:queue/push {"event":{"fn":"sanguosha:prompt/resume","suspended":$(suspended)}}
