# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function sanguosha:input/context
execute if entity @s[tag=sgs.player,tag=ct.player] if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 0 run function sanguosha:spectator/sync
execute unless score #input_ok sgs_ctx matches 1 run return 0
execute if score @s sgs_notice matches 1.. run scoreboard players remove @s sgs_notice 1
execute if score @s sgs_aimttl matches 1.. run scoreboard players remove @s sgs_aimttl 1
execute unless score @s sgs_aimttl matches 1.. run scoreboard players set @s sgs_aim 0
execute if items entity @s weapon.offhand *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run function sanguosha:input/f
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need unless score @s sgs_prompt_epoch = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_epoch run function sanguosha:input/prepare_prompt
execute if score @s sgs_headmode matches 1 run function sanguosha:targeting/head_hint
scoreboard players add @s sgs_step 1
execute if score @s sgs_step matches 10.. run function sanguosha:input/sync
execute if score @s sgs_step matches 10.. run scoreboard players set @s sgs_step 0
