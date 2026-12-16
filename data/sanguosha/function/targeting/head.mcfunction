scoreboard players set #head_present sgs_ctx 1
data modify storage sanguosha:input head set value {}
data modify storage sanguosha:input head.table set from storage sanguosha:input table
data modify storage sanguosha:input head.owner set from storage sanguosha:input owner
data modify storage sanguosha:input head.epoch set from storage sanguosha:input epoch
$data modify storage sanguosha:input head.slot set value $(slot)
execute store result storage sanguosha:input head.target int 1 run scoreboard players get @s sgs_seat
data modify storage sanguosha:input head.profile set from entity @s data.sgs.profile
data modify storage sanguosha:input head.name set from entity @s data.sgs.name
execute as @a[tag=sgs.operator,limit=1] run function sanguosha:targeting/head_item with storage sanguosha:input head
