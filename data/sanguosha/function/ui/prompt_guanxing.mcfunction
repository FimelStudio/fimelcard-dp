# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui choices set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.remaining
function sanguosha:ui/guanxing_loop
function sanguosha:ui/button {"label":{"text":"完成观星","color":"yellow"},"code":14}
