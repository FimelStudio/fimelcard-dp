execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run return 0
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_face matches 1 run return run function sanguosha:turn/turned with storage sanguosha:runtime frame
$scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn $(actor)
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase matches 0 as @a[tag=sgs.audience] run function sanguosha:audio/stop_music
scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase 1
scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_slash 0
scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_slashany 0
scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_drunk 0
scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_luoyi 0
scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_skipdraw 0
scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_skipplay 0
scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_rende 0
scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_rendeheal 0
scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_wineused 0
data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.used set value []
data remove entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.ext.tianyi
data remove entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.ext.shuangxiong
data remove entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.ext.skip_judge
# 原中文：["[三国杀] ","的回合开始。"]
tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.turn.begin.text_001","fallback":"[三国杀] ","color":"gold"},{"nbt":"data.sgs.name","entity":"@e[type=minecraft:marker,tag=sgs.actor,limit=1]","interpret":true},{"translate":"fimel_card.game.24.sanguosha.turn.begin.text_002","fallback":"的回合开始。","color":"yellow"}]
$function sanguosha:queue/push {"event":{"fn":"sanguosha:turn/after_prepare","actor":$(actor)}}
function sanguosha:hooks/prepare with storage sanguosha:runtime frame
function sanguosha:system/bump
