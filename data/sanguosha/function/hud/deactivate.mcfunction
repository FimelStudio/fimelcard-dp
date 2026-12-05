execute unless entity @s[tag=sgs.hud] run return 0
data modify storage fimel_title:io panel_buffer set value []
scoreboard players operation panel_id fbt_io = @s sgs_panel
function fimel_title:replace_panel
execute if score @s fbt_panel = @s sgs_panel run scoreboard players operation @s fbt_panel = @s sgs_prevpanel
execute store result storage sanguosha:hud panel int 1 run scoreboard players get @s sgs_panel
function sanguosha:hud/forget with storage sanguosha:hud
tag @s remove sgs.hud
title @s actionbar {text:""}
