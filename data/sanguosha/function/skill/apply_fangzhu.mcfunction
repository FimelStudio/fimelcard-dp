scoreboard players operation #lost_hp sgs_ctx = @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_maxhp
scoreboard players operation #lost_hp sgs_ctx -= @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hp
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]
function sanguosha:queue/context with storage sanguosha:runtime frame
execute store result storage sanguosha:runtime heal.n int 1 run scoreboard players get #lost_hp sgs_ctx
execute if score #lost_hp sgs_ctx matches 1.. as @e[type=minecraft:marker,tag=sgs.target,limit=1] run function sanguosha:deck/draw with storage sanguosha:runtime heal
scoreboard players operation @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_face *= #minus_one sgs_ctx
scoreboard players add @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_face 1
function sanguosha:feedback/skill {key:"fangzhu"}
function sanguosha:ext/face_notice
function sanguosha:system/bump
