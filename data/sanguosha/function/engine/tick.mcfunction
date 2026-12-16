# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute if score @s ct_paused matches 1 run return 0
function sanguosha:system/context
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.auto_pass_ticks run function sanguosha:response/delay_tick
function sanguosha:queue/step
function sanguosha:queue/step
function sanguosha:queue/step
function sanguosha:queue/step
function sanguosha:queue/step
function sanguosha:queue/step
function sanguosha:queue/step
function sanguosha:queue/step
function sanguosha:fx/tick
function sanguosha:targeting/tick
execute if score @s sgs_dirty matches 1 run function sanguosha:system/refresh
scoreboard players add @s sgs_clock 1
execute if score @s sgs_clock matches 5.. run function sanguosha:system/slow_tick
