data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.allowed append value {code:1501}
scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx
scoreboard players add #ui_code sgs_ctx 1501
execute store result storage sanguosha:ui skill_command.command int 1 run scoreboard players get #ui_code sgs_ctx
function sanguosha:ddz/panel_landlord_own with storage sanguosha:ui skill_command
