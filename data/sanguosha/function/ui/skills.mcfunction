# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui skills set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.skills
function sanguosha:ui/skill_loop
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon{key:"spear"} run function sanguosha:ui/button {"label":{"text":"发动丈八蛇矛","color":"aqua"},"code":399}
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon{key:"halberd"} run function sanguosha:ui/button {"label":{"text":"方天画戟 · 额外目标","color":"aqua"},"code":398}
