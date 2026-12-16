# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.selected[{id:$(id)}] run return run function sanguosha:ui/remove_cost {id:$(id)}
$data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.selected append value {id:$(id),zone:"$(zone)"}
function sanguosha:system/bump
function sanguosha:ui/open
