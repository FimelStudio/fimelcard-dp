# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players operation #target sgs_ctx = #code sgs_ctx
scoreboard players remove #target sgs_ctx 400
data modify storage sanguosha:ui picked set value {seat:0}
execute store result storage sanguosha:ui picked.seat int 1 run scoreboard players get #target sgs_ctx
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 run return run function sanguosha:ui/prompt_target with storage sanguosha:ui picked
scoreboard players set #same_target sgs_ctx 0
execute if score @s sgs_pick = #target sgs_ctx run scoreboard players set #same_target sgs_ctx 1
scoreboard players operation @s sgs_pick = #target sgs_ctx
execute if score #same_target sgs_ctx matches 1 run scoreboard players set @s sgs_pick 0
scoreboard players operation @s sgs_aim = @s sgs_pick
scoreboard players set @s sgs_aimttl 200
function sanguosha:ui/open
