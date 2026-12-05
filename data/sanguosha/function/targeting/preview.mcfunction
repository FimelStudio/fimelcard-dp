execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_aimmode matches 0 run function sanguosha:targeting/scan
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_aimmode matches 0 run scoreboard players operation #highlight sgs_ctx = @s sgs_aim
data remove storage sanguosha:input preview
scoreboard players operation #preview_seat sgs_ctx = @s sgs_seat
scoreboard players set #preview_pending sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat = #preview_seat sgs_ctx if data entity @s data.sgs.pending.id run scoreboard players set #preview_pending sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_aimmode matches 1 if score #preview_pending sgs_ctx matches 1 run data modify storage sanguosha:input preview set from entity @s SelectedItem.components."minecraft:custom_data".sanguosha
execute if data storage sanguosha:input preview{head:1b} run function sanguosha:targeting/preview_head with storage sanguosha:input preview
