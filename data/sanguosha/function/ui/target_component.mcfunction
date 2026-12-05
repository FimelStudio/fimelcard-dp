# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$data modify storage sanguosha:ui target_line set value {text:"",color:"white",extra:[{object:"player",player:$(profile),hat:true},{text:" "},$(name)]}
$execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 0 if score @s sgs_pick matches $(seat) run data modify storage sanguosha:ui target_line.color set value "yellow"
$execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.target_objects[{seat:$(seat)}] run data modify storage sanguosha:ui target_line.color set value "yellow"
scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx
$scoreboard players add #ui_code sgs_ctx $(seat)
scoreboard players add #ui_code sgs_ctx 400
scoreboard players operation #target_allowed sgs_ctx = #ui_code sgs_ctx
scoreboard players operation #target_allowed sgs_ctx -= #ui_base sgs_ctx
execute store result storage sanguosha:ui target_allowed.code int 1 run scoreboard players get #target_allowed sgs_ctx
data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.allowed append from storage sanguosha:ui target_allowed
execute store result storage sanguosha:ui target_command.command int 1 run scoreboard players get #ui_code sgs_ctx
function sanguosha:ui/target_command with storage sanguosha:ui target_command
data modify storage sanguosha:ui dialog.body append value {type:"minecraft:plain_message",width:470,contents:{text:""}}
data modify storage sanguosha:ui dialog.body[-1].contents set from storage sanguosha:ui target_line
