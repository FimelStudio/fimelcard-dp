# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.choices[{id:$(id)}] run return 0
$data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.offered_card set value $(id)
function sanguosha:prompt/accept
