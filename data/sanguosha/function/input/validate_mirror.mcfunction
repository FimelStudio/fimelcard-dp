# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players set #mirror_ok sgs_ctx 0
$execute unless score @s sgs_table matches $(table) run return 0
$execute unless score @s sgs_seat matches $(owner) run return 0
$execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_epoch matches $(epoch) run return 0
scoreboard players set #mirror_ok sgs_ctx 1
