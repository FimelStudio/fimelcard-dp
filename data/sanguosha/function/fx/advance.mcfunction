execute unless data entity @s data.fx.targets[0] run return run function sanguosha:fx/finish
data modify entity @s data.fx.target set from entity @s data.fx.targets[0]
data remove entity @s data.fx.targets[0]
function sanguosha:fx/segment with entity @s data.fx
data modify entity @s data.fx.from set from entity @s data.fx.target
execute store result score #victim sgs_ctx run data get entity @s data.fx.target
data modify storage sanguosha:fx subtitle set from entity @s data.fx.subtitle
execute as @a[tag=sgs.audience] if score @s sgs_seat = #victim sgs_ctx at @s run function sanguosha:feedback/target_player
execute if score #victim sgs_ctx matches 0 run function sanguosha:fx/notify_mass
