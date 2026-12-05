# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute unless data storage sanguosha:ui $(path)[$(index)] run return 0
$function sanguosha:ui/target_style {path:"$(path)[$(index)]"}
$scoreboard players set #style_next sgs_ctx $(index)
scoreboard players add #style_next sgs_ctx 1
$data modify storage sanguosha:ui style_next set value {path:"$(path)",index:0}
execute store result storage sanguosha:ui style_next.index int 1 run scoreboard players get #style_next sgs_ctx
function sanguosha:ui/target_style_children with storage sanguosha:ui style_next
