# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.chosen_option
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt set from storage sanguosha:runtime prompt
scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait 1
execute store result score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need run data get storage sanguosha:runtime prompt.actor
function sanguosha:system/bump
function sanguosha:feedback/prompt
