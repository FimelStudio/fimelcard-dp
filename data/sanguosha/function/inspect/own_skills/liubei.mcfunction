data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.allowed append value {code:312}
scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx
scoreboard players add #ui_code sgs_ctx 312
execute store result storage sanguosha:ui skill_command.command int 1 run scoreboard players get #ui_code sgs_ctx
function sanguosha:inspect/skill_click/liubei_rende with storage sanguosha:ui skill_command
data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.allowed append value {code:313}
scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx
scoreboard players add #ui_code sgs_ctx 313
execute store result storage sanguosha:ui skill_command.command int 1 run scoreboard players get #ui_code sgs_ctx
function sanguosha:inspect/skill_click/liubei_jijiang with storage sanguosha:ui skill_command
