execute unless score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_alive matches 1 run return 0
$scoreboard players set #ignore_armor sgs_ctx $(ignore_armor)
$execute if score #ignore_armor sgs_ctx matches 0 if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.armor{key:"renwang_shield"} unless data storage sanguosha:runtime frame{skill:"shensu"} if predicate {condition:"minecraft:value_check",value:$(red),range:0} run return run function sanguosha:combat/armor_stopped {key:"renwang_shield"}
execute if score #ignore_armor sgs_ctx matches 0 if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.armor{key:"vine"} if data storage sanguosha:runtime frame{element:"normal"} run return run function sanguosha:combat/armor_stopped {key:"vine"}
execute if data storage sanguosha:runtime frame{unavoidable:1} run return run function sanguosha:slash/hit with storage sanguosha:runtime frame
data modify storage sanguosha:runtime frame.need set value 1
execute if score @e[type=minecraft:marker,tag=sgs.source,limit=1] sgs_hero matches 24 run data modify storage sanguosha:runtime frame.need set value 2
data modify storage sanguosha:runtime frame.responded set value 0
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.target
# 原中文：["打出闪抵消这张杀；也可使用合法技能、八卦阵或选择不响应。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"jink","prompt_text":{"translate":"fimel_card.game.24.sanguosha.slash.armor.text_001","fallback":"打出闪抵消这张杀；也可使用合法技能、八卦阵或选择不响应。","color":"yellow"},"accept":"sanguosha:slash/avoided","reject":"sanguosha:slash/hit"}
function sanguosha:prompt/open
