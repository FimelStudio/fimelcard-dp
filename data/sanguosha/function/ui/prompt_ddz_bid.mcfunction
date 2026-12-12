# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui heroes set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.ddz.candidates
function sanguosha:ui/sort_heroes
data modify storage sanguosha:ui grid set value {text:"",extra:[]}
scoreboard players set #hero_grid_row sgs_ctx 0
function sanguosha:ui/hero_grid_rows
data remove storage sanguosha:ui grid.extra[].click_event
data remove storage sanguosha:ui grid.extra[].hover_event.value.extra[-1]
data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.allowed set value []
data modify storage sanguosha:ui dialog.body append value {type:"minecraft:plain_message",width:470,contents:{text:""}}
data modify storage sanguosha:ui dialog.body[-1].contents set from storage sanguosha:ui grid
execute store result score #bid_high sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.ddz.bid
execute if score #bid_high sgs_ctx matches ..0 run function sanguosha:ui/button {"label":{"text":"叫1分","color":"yellow"},"code":801}
execute if score #bid_high sgs_ctx matches ..1 run function sanguosha:ui/button {"label":{"text":"叫2分","color":"yellow"},"code":802}
execute if score #bid_high sgs_ctx matches ..2 run function sanguosha:ui/button {"label":{"text":"叫3分","color":"yellow"},"code":803}
function sanguosha:ui/button {"label":{"text":"不叫","color":"white"},"code":800}
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_heromode matches 1 run function sanguosha:ui/text {"text":{"text":"当前为自选：叫分后可从全部未选武将中选择，上方仅为参考备选。","color":"white"}}
