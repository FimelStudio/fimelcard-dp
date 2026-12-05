$execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing[{id:$(card)}] run return 0
$data modify storage sanguosha:runtime moved_delayed set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing[{id:$(card)}]
data modify storage sanguosha:runtime moved_delayed.as_key set value "lightning"
data modify storage sanguosha:runtime moved_delayed.as_kind set value 21
data modify entity @s data.sgs.judges append from storage sanguosha:runtime moved_delayed
$data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing[{id:$(card)}]
scoreboard players set #lightning_found sgs_ctx 1

function sanguosha:feedback/chat_type {kind:21}
tellraw @a[tag=sgs.audience] [{text:"[三国杀] ",color:"gold"},{nbt:"chat_type",storage:"sanguosha:runtime",interpret:true},{text:" 从 ",color:"gray"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.actor,limit=1]",interpret:true},{text:" 的判定区转移至 ",color:"yellow"},{nbt:"data.sgs.name",entity:"@s",interpret:true},{text:" 的判定区。",color:"yellow"}]
