$execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing[{id:$(card)}] run data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing[{id:$(card)}]
$data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing[{id:$(card)}]
data modify storage sanguosha:runtime gain_materials set from storage sanguosha:runtime frame.materials
function sanguosha:skill/jianxiong_materials
function sanguosha:feedback/skill {key:"jianxiong"}
function sanguosha:system/bump
