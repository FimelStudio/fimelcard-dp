scoreboard players operation #caption_id sgs_ctx = @e[tag=sgs.draw_entity,limit=1] sgs_vid
scoreboard players add #caption_id sgs_ctx 1000
data modify storage sanguosha:visual last_caption set value {text:"",font:"card:sanguosha/hud",color:"yellow"}
execute if data entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.last_play.public_label run data modify storage cardtable:i18n value set from entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.last_play.public_label
execute if data entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.last_play.public_label run function sanguosha:i18n/coerce
execute if data entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.last_play.public_label run function cardtable:i18n/clear_content {"source":"storage","target":"sanguosha:visual","path":"last_caption"}
execute if data entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.last_play.public_label run data modify storage sanguosha:visual last_caption merge from storage cardtable:i18n component
execute as @e[type=minecraft:text_display,tag=sgs.visual] if score @s ct_id = #vis_table sgs_ctx if score @s sgs_vid = #caption_id sgs_ctx run data modify entity @s text set from storage sanguosha:visual last_caption
execute unless data entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.last_play run return 0
execute if data entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.last_play.cards[0] run data modify storage sanguosha:visual physical set from entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.last_play.cards[0]
execute if data entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.last_play.cards[0] run return run function sanguosha:visual/physical with storage sanguosha:visual physical
data modify storage sanguosha:visual model set from entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.last_play.key
function sanguosha:visual/last_virtual with storage sanguosha:visual
