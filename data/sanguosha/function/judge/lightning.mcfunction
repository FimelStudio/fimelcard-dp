scoreboard players set #struck sgs_ctx 0
$execute if predicate {condition:"minecraft:value_check",value:$(jsuit),range:0} if predicate {condition:"minecraft:value_check",value:$(jrank),range:{min:2,max:9}} run scoreboard players set #struck sgs_ctx 1
execute unless score #struck sgs_ctx matches 1 run return run function sanguosha:judge/pass_lightning with storage sanguosha:runtime frame
scoreboard players operation #victim sgs_ctx = @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_seat
execute as @a[tag=sgs.audience] if score @s sgs_seat = #victim sgs_ctx at @s run function sanguosha:feedback/lightning_player
data modify storage sanguosha:runtime frame.amount set value 3
data modify storage sanguosha:runtime frame.source set value 0
data modify storage sanguosha:runtime frame.element set value "thunder"
data modify storage sanguosha:runtime frame.fn set value "sanguosha:damage/start"
function sanguosha:queue/copy
