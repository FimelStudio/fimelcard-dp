tag @s add sgs.player
scoreboard players operation @s sgs_table = @s ct_id
scoreboard players operation @s sgs_seat = @s ct_seat
scoreboard players operation @s sgs_order = #join_order sgs_ctx
scoreboard players set @s sgs_alive 1
scoreboard players set @s sgs_step 0
scoreboard players set @s sgs_headmode 0
scoreboard players reset @s sgs_prompt_epoch
scoreboard players set @s sgs_drop 0
scoreboard players set @s sgs_ui 0
scoreboard players set @s sgs_cast 0
scoreboard players set @s sgs_hint 0
scoreboard players set @s sgs_notice 0
scoreboard players set @s sgs_aimttl 0
scoreboard players set @s sgs_aim 0
scoreboard players set @s sgs_pick 0
scoreboard players set @s sgs_selected 0
scoreboard players set @s sgs_musicttl 0
function sanguosha:name/capture
tag @e[tag=sgs.new] remove sgs.new
# 原中文：["玩家"]
summon minecraft:marker ~ ~ ~ {Tags:["sgs.part","sgs.new"],data:{sgs:{hand:[],equipment:{},judges:[],used:[],hero:{},name:{"translate":"fimel_card.game.24.sanguosha.player.join.text_001","fallback":"玩家"},profile:{}}}}
scoreboard players operation @e[type=minecraft:marker,tag=sgs.new,limit=1] ct_id = @s ct_id
scoreboard players operation @e[type=minecraft:marker,tag=sgs.new,limit=1] sgs_table = @s sgs_table
scoreboard players operation @e[type=minecraft:marker,tag=sgs.new,limit=1] sgs_seat = @s sgs_seat
scoreboard players operation @e[type=minecraft:marker,tag=sgs.new,limit=1] sgs_order = @s sgs_order
data modify entity @e[type=minecraft:marker,tag=sgs.new,limit=1] data.sgs.uuid set from entity @s UUID
data modify entity @e[type=minecraft:marker,tag=sgs.new,limit=1] data.sgs.profile.id set from entity @s UUID
data modify entity @e[type=minecraft:marker,tag=sgs.new,limit=1] data.sgs.name set from storage sanguosha:runtime name
execute as @e[type=minecraft:marker,tag=sgs.new,limit=1] run function sanguosha:player/part_init
tag @e[tag=sgs.new] remove sgs.new
scoreboard players add #join_order sgs_ctx 1
