$scoreboard players set #caption_id sgs_ctx $(id)
scoreboard players add #caption_id sgs_ctx 1000
scoreboard players set #caption_found sgs_ctx 0
execute as @e[type=minecraft:text_display,tag=sgs.visual] if score @s ct_id = #vis_table sgs_ctx if score @s sgs_vid = #caption_id sgs_ctx run scoreboard players set #caption_found sgs_ctx 1
$execute if score #caption_found sgs_ctx matches 0 positioned ~$(x) ~1.24 ~$(z) summon minecraft:text_display run function sanguosha:visual/init_last_caption
