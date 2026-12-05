scoreboard players operation #gallery_request sgs_ctx = @s sgs_gallery
scoreboard players set @s sgs_gallery 0
scoreboard players enable @s sgs_gallery
execute if score #gallery_request sgs_ctx matches 3 run return run function sanguosha:gallery/back_settings
execute if score #gallery_request sgs_ctx matches 4 run return run function sanguosha:gallery/back_rules
execute unless score #gallery_request sgs_ctx matches 1..2 run return 0
data modify storage sanguosha:gallery dialog.action set value {"label":{"text":"返回设置"},"width":200,"action":{"type":"minecraft:run_command","command":"trigger sgs_gallery set 3"}}
execute if score #gallery_request sgs_ctx matches 2 run data modify storage sanguosha:gallery dialog.action set value {"label":{"text":"返回规则"},"width":200,"action":{"type":"minecraft:run_command","command":"trigger sgs_gallery set 4"}}
function sanguosha:gallery/show with storage sanguosha:gallery
