# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui fragment set value {text:"",font:"card:sanguosha/dialog",color:"white",shadow_color:0,click_event:{action:"run_command",command:""},hover_event:{action:"show_text",value:{text:""}}}
$data modify storage cardtable:i18n value set from storage sanguosha:catalog public_glyphs.c$(id)[$(slice)]
function sanguosha:i18n/coerce
function cardtable:i18n/clear_content {"source":"storage","target":"sanguosha:ui","path":"fragment"}
data modify storage sanguosha:ui fragment merge from storage cardtable:i18n component
$data modify storage sanguosha:ui fragment.hover_event.value set from storage sanguosha:catalog messages.cards.c$(id).hover_event.value
scoreboard players operation #gx_code sgs_ctx = #gx_base sgs_ctx
$scoreboard players add #gx_code sgs_ctx $(id)
data modify storage sanguosha:ui gx_allowed set value {code:0}
execute store result storage sanguosha:ui gx_allowed.code int 1 run scoreboard players get #gx_code sgs_ctx
$execute if predicate {condition:"minecraft:value_check",value:$(slice),range:0} run data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.allowed append from storage sanguosha:ui gx_allowed
scoreboard players operation #ui_code sgs_ctx = #ui_base sgs_ctx
scoreboard players operation #ui_code sgs_ctx += #gx_code sgs_ctx
execute store result storage sanguosha:ui gx_cell.command int 1 run scoreboard players get #ui_code sgs_ctx
function sanguosha:ui/fragment_command with storage sanguosha:ui gx_cell
data modify storage sanguosha:ui grid.extra append from storage sanguosha:ui fragment
