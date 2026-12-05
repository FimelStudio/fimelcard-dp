# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute unless score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need run return 0
scoreboard players operation #number sgs_ctx = #code sgs_ctx
scoreboard players remove #number sgs_ctx 800
execute store result entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.offered_card int 1 run scoreboard players get #number sgs_ctx
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt{prompt_kind:"direction"} if score #number sgs_ctx matches 1 run scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_direction 1
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt{prompt_kind:"direction"} if score #number sgs_ctx matches 2 run scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_direction -1
function sanguosha:prompt/accept
