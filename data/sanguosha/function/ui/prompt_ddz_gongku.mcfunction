# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hp < @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_maxhp run function sanguosha:ui/button {"label":{"text":"回复1点体力","color":"green"},"code":801}
function sanguosha:ui/button {"label":{"text":"摸两张牌","color":"aqua"},"code":802}
