# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$data modify storage sanguosha:ui gx_cards set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.$(zone)
$scoreboard players set #gx_base sgs_ctx $(base)
data modify storage sanguosha:ui grid set value {text:"",extra:[]}
scoreboard players set #gx_slice sgs_ctx 0
function sanguosha:ui/guanxing_slices
data modify storage sanguosha:ui dialog.body append value {type:"minecraft:plain_message",width:470,contents:{text:""}}
data modify storage sanguosha:ui dialog.body[-1].contents set from storage sanguosha:ui grid
