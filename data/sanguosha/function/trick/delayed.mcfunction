$data modify storage sanguosha:runtime delayed set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing[{id:$(card)}]
$data modify storage sanguosha:runtime delayed.as_key set value "$(as_key)"
$data modify storage sanguosha:runtime delayed.as_kind set value $(kind)
data modify entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.judges append from storage sanguosha:runtime delayed
$data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing[{id:$(card)}]
function sanguosha:system/bump

function sanguosha:feedback/chat_type with storage sanguosha:runtime frame
tellraw @a[tag=sgs.audience] [{text:"[三国杀] ",color:"gold"},{nbt:"chat_type",storage:"sanguosha:runtime",interpret:true},{text:" 已置入 ",color:"yellow"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.target,limit=1]",interpret:true},{text:" 的判定区。",color:"yellow"}]
