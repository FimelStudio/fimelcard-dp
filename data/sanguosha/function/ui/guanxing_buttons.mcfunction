# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$scoreboard players set #gx sgs_ctx $(id)
scoreboard players add #gx sgs_ctx 900
$data modify storage sanguosha:ui gx_button set value {label:{text:"$(label) → 顶"},code:0}
execute store result storage sanguosha:ui gx_button.code int 1 run scoreboard players get #gx sgs_ctx
function sanguosha:ui/button with storage sanguosha:ui gx_button
scoreboard players add #gx sgs_ctx 200
$data modify storage sanguosha:ui gx_button.label set value {text:"$(label) → 底"}
execute store result storage sanguosha:ui gx_button.code int 1 run scoreboard players get #gx sgs_ctx
function sanguosha:ui/button with storage sanguosha:ui gx_button
