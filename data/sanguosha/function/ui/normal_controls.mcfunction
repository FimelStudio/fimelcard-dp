# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase matches 5 run return run function sanguosha:ui/discard_controls
function sanguosha:ui/button {"label":{"text":"使用选中的牌","color":"yellow"},"code":10}
function sanguosha:ui/button {"label":{"text":"弃置选中的牌","color":"yellow"},"code":11}
function sanguosha:ui/button {"label":{"text":"结束出牌阶段","color":"yellow"},"code":12}
function sanguosha:ui/button {"label":{"text":"取消技能转换／选人","color":"gray"},"code":17}
function sanguosha:ui/targets
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run function sanguosha:ui/skills
execute if score @s sgs_cast matches 1.. run function sanguosha:ui/equipment
function sanguosha:ui/text {"text":{"text":"直接按出牌键也能使用快捷栏的牌。手牌超过9张时，前8张保留在快捷栏，其余同时显示在屏幕下方。","color":"gray"}}
