# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute store result score #auto_pass_ticks sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.auto_pass_ticks
scoreboard players remove #auto_pass_ticks sgs_ctx 1
execute store result entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.auto_pass_ticks int 1 run scoreboard players get #auto_pass_ticks sgs_ctx
execute if score #auto_pass_ticks sgs_ctx matches ..0 as @a[tag=sgs.audience] if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need run function sanguosha:response/delay_finish
