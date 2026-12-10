# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute unless score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need run return 0
execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt{prompt_kind:"guanxing"} run return 0
scoreboard players operation #gx_id sgs_ctx = #code sgs_ctx
scoreboard players remove #gx_id sgs_ctx 1100
data modify storage sanguosha:ui picked set value {id:0,zone:"bottom",from:"top"}
execute store result storage sanguosha:ui picked.id int 1 run scoreboard players get #gx_id sgs_ctx
function sanguosha:skill/guanxing_pick with storage sanguosha:ui picked
function sanguosha:ui/open
