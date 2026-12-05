execute store result score #fx_kind sgs_ctx run data get entity @s data.fx.kind
execute store result score #fx_source sgs_ctx run data get entity @s data.fx.source
execute if score #fx_kind sgs_ctx matches 11..12 as @a[tag=sgs.audience] unless score @s sgs_seat = #fx_source sgs_ctx at @s run function sanguosha:feedback/target_player
execute if score #fx_kind sgs_ctx matches 13..14 as @a[tag=sgs.audience] at @s run function sanguosha:feedback/target_player
