execute unless data entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.hero.key run return 0
execute if score @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_chain matches 1 as @e[tag=sgs.draw_entity,limit=1] at @s run tp @s ~ ~ ~ ~90 0
scoreboard players operation #hero_hit_vid sgs_ctx = @e[tag=sgs.draw_entity,limit=1] sgs_vid
execute as @e[type=minecraft:interaction,tag=sgs.visual] if score @s ct_id = #vis_table sgs_ctx if score @s sgs_vid = #hero_hit_vid sgs_ctx store result entity @s width float 0.0001 run data get entity @e[tag=sgs.draw_entity,limit=1] transformation.scale[0] 6250
execute if score @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] sgs_chain matches 1 as @e[type=minecraft:interaction,tag=sgs.visual] if score @s ct_id = #vis_table sgs_ctx if score @s sgs_vid = #hero_hit_vid sgs_ctx store result entity @s width float 0.0001 run data get entity @e[tag=sgs.draw_entity,limit=1] transformation.scale[0] 10000
data modify storage sanguosha:visual model set from entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.hero.key
function sanguosha:visual/hero_model with storage sanguosha:visual
