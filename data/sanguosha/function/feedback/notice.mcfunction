execute unless entity @s[tag=sgs.hud] run function sanguosha:hud/activate
$data modify storage sanguosha:hud incoming set value $(text)
execute store result storage sanguosha:hud panel int 1 run scoreboard players get @s sgs_panel
function sanguosha:hud/store_notice with storage sanguosha:hud
scoreboard players set @s sgs_notice 80
function sanguosha:system/dirty
