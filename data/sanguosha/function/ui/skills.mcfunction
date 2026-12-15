# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui skills set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.skills
function sanguosha:ui/skill_loop
# 原中文：["发动丈八蛇矛"]
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon{key:"spear"} run function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.skills.text_001","fallback":"发动丈八蛇矛","color":"aqua"},"code":399}
# 原中文：["方天画戟 · 额外目标"]
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon{key:"halberd"} run function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.skills.text_002","fallback":"方天画戟 · 额外目标","color":"aqua"},"code":398}
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 0 if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.kingdom{key:"qun"} unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_role matches 1 if entity @e[type=minecraft:marker,tag=sgs.board,scores={sgs_role=1,sgs_hero=35,sgs_alive=1}] run function sanguosha:ui/skill_text_huangtian
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 0 if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.kingdom{key:"wu"} unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_role matches 1 if entity @e[type=minecraft:marker,tag=sgs.board,scores={sgs_role=1,sgs_hero=44,sgs_alive=1}] run function sanguosha:ui/skill_text_zhiba
