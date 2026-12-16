# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$scoreboard players set #equip_code sgs_ctx $(id)
scoreboard players add #equip_code sgs_ctx 1300
# 原中文：["装备：$(label)"]
$data modify storage sanguosha:ui equipped_button set value {label:{"translate":"fimel_card.game.24.sanguosha.ui.equipment_label.text_001","fallback":"装备：%1$s","with":[$(label)],color:"aqua"},code:0}
$execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 if score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_need if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.selected[{id:$(id)}] run data modify storage sanguosha:ui equipped_button.label.color set value "yellow"
execute store result storage sanguosha:ui equipped_button.code int 1 run scoreboard players get #equip_code sgs_ctx
function sanguosha:ui/button with storage sanguosha:ui equipped_button
