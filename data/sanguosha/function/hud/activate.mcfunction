execute unless data storage fimel_title:io panels run function fimel_title:code/load
execute if entity @s[tag=sgs.hud] run return 0
scoreboard players set @s sgs_prevpanel 0
execute if score @s fbt_panel matches 1.. run scoreboard players operation @s sgs_prevpanel = @s fbt_panel
function fimel_title:new_panel {id:"@s sgs_panel"}
tag @s add sgs.hud
