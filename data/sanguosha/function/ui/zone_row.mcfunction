# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute unless data storage sanguosha:ui zone_cards[0] run return 0
# 原中文：["$(name)"]
$function sanguosha:ui/text {text:{"translate":"fimel_card.game.24.sanguosha.ui.zone_row.text_001","fallback":"%1$s","with":[$(name)],color:"gold"}}
data modify storage sanguosha:ui back_options set value []
function sanguosha:ui/zone_map_loop
data modify storage sanguosha:ui grid set value {text:"",extra:[]}
scoreboard players set #back_row sgs_ctx 0
function sanguosha:ui/back_rows
data modify storage sanguosha:ui dialog.body append value {type:"minecraft:plain_message",width:470,contents:{text:""}}
data modify storage sanguosha:ui dialog.body[-1].contents set from storage sanguosha:ui grid
