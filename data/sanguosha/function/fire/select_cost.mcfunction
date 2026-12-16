function sanguosha:input/read_card with storage sanguosha:input dropped
execute unless score #owned sgs_ctx matches 1 run return 0
data modify storage sanguosha:runtime frame set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt
scoreboard players set #eligible sgs_ctx 0
function sanguosha:response/eligibility
execute unless score #eligible sgs_ctx matches 1 run return run function sanguosha:ui/open
execute store result score @s sgs_selected run data get storage sanguosha:input dropped.id
function sanguosha:ui/open
