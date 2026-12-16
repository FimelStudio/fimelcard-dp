function sanguosha:system/player_context
execute unless score #found sgs_ctx matches 1 run return 0
function sanguosha:hud/activate
tag @a[tag=sgs.viewer] remove sgs.viewer
tag @s add sgs.viewer
scoreboard players operation #viewer_seat sgs_ctx = @s sgs_seat
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat = #viewer_seat sgs_ctx run scoreboard players operation #viewer_order sgs_ctx = @s sgs_order
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat = #viewer_seat sgs_ctx run scoreboard players operation #viewer_team sgs_ctx = @s sgs_team
scoreboard players set #hud_left sgs_ctx 0
scoreboard players set #hud_right sgs_ctx 0
data modify storage fimel_title:io panel_buffer set value []
data modify storage fimel_title:io text_buffer set value []
data modify storage fimel_title:io neg_text_buffer set value []
scoreboard players set #hud_offset sgs_ctx 0
function sanguosha:hud/rows
function sanguosha:hud/overflow
execute if score @s sgs_notice matches 1.. run function sanguosha:hud/notice
execute unless score @s sgs_notice matches 1.. run function sanguosha:hud/status
scoreboard players operation panel_id fbt_io = @s sgs_panel
function fimel_title:replace_panel
scoreboard players operation @s fbt_panel = @s sgs_panel
