# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$scoreboard players set #equip_code sgs_ctx $(id)
scoreboard players add #equip_code sgs_ctx 1300
$data modify storage sanguosha:ui equipped_button set value {label:{text:"装备：$(label)",color:"aqua"},code:0}
execute store result storage sanguosha:ui equipped_button.code int 1 run scoreboard players get #equip_code sgs_ctx
function sanguosha:ui/button with storage sanguosha:ui equipped_button
