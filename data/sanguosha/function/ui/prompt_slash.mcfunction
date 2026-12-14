# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function sanguosha:ui/hand
# 原中文：["请求激将"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 0 if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_role matches 1 if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 8 unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt{lord_used:1} if score #lord_available sgs_ctx matches 1 run function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_slash.text_001","fallback":"请求激将","color":"light_purple"},"code":16}
# 原中文：["丈八蛇矛：两张当杀"]
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon{key:"spear"} if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[1] run function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_slash.text_002","fallback":"丈八蛇矛：两张当杀","color":"aqua"},"code":399}
# 原中文：["不响应／放弃"]
function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_slash.text_003","fallback":"不响应／放弃","color":"gray"},"code":13}
function sanguosha:response/available
data modify storage sanguosha:ui response_equipment set from storage sanguosha:response equipment
function sanguosha:ui/response_equipment
