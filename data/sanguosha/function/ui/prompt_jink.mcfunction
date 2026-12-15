# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function sanguosha:ui/hand
function sanguosha:ui/eight_button
# 原中文：["请求护驾"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 0 if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_role matches 1 if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 1 unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt{lord_used:1} if score #lord_available sgs_ctx matches 1 run function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_jink.text_001","fallback":"请求护驾","color":"light_purple"},"code":16}
# 原中文：["不响应／放弃"]
function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_jink.text_002","fallback":"不响应／放弃","color":"gray"},"code":13}
function sanguosha:response/available
data modify storage sanguosha:ui response_equipment set from storage sanguosha:response equipment
function sanguosha:ui/response_equipment
