execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 2 run return 0
execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_team matches 1 run return 0
execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase matches 2 run return 0
$execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.judges[{id:$(ddz_judge)}] run return 0
function sanguosha:skill/validate
execute unless score #selection_ok sgs_ctx matches 1 run return 0
function sanguosha:skill/discard_selected
$data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard append from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.judges[{id:$(ddz_judge)}]
$data remove entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.judges[{id:$(ddz_judge)}]
tellraw @a[tag=sgs.audience] {"text":"[三国杀] 地主发动【飞扬】，弃置两张手牌并移除自己判定区的一张牌。","color":"gold"}
function sanguosha:system/bump
