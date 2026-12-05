# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.allowed append value {code:$(code)}
scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx
$scoreboard players add #ui_code sgs_ctx $(code)
$data modify storage sanguosha:ui button set value {label:$(label),width:130,action:{type:"minecraft:run_command",command:""}}
execute store result storage sanguosha:ui command int 1 run scoreboard players get #ui_code sgs_ctx
function sanguosha:ui/button_command with storage sanguosha:ui
data modify storage sanguosha:ui dialog.actions append from storage sanguosha:ui button
