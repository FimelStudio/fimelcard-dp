execute store result storage sanguosha:visual health.maximum int 1 run scoreboard players get @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_maxhp
execute store result score #shown_hp sgs_ctx run scoreboard players get @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_hp
execute if score #shown_hp sgs_ctx matches ..0 run scoreboard players set #shown_hp sgs_ctx 0
execute store result storage sanguosha:visual health.hp int 1 run scoreboard players get #shown_hp sgs_ctx
function sanguosha:inspect/health_image with storage sanguosha:visual health
function sanguosha:ui/show with storage sanguosha:ui dialog
