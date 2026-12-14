execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon{key:"halberd"} run return 0
execute store result score #halberd_hand sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand
# 原中文：["方天画戟的额外目标只在使用最后一张手牌杀时生效。"]
execute unless score #halberd_hand sgs_ctx matches 1 run return run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.skill.halberd_start.text_001","fallback":"方天画戟的额外目标只在使用最后一张手牌杀时生效。","color":"red"}}
data modify storage sanguosha:runtime response set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[0]
data modify storage sanguosha:runtime response.zone set value "hand"
execute as @a[tag=sgs.operator,limit=1] run function sanguosha:input/prepare
scoreboard players set #is_slash sgs_ctx 0
execute if data storage sanguosha:runtime frame{kind:1} run scoreboard players set #is_slash sgs_ctx 1
execute if data storage sanguosha:runtime frame{kind:5} run scoreboard players set #is_slash sgs_ctx 1
execute if data storage sanguosha:runtime frame{kind:6} run scoreboard players set #is_slash sgs_ctx 1
# 原中文：["最后一张牌需要是杀，或先启用合法的杀转换技能。"]
execute unless score #is_slash sgs_ctx matches 1 run return run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.skill.halberd_start.text_002","fallback":"最后一张牌需要是杀，或先启用合法的杀转换技能。","color":"red"}}
data modify storage sanguosha:runtime frame.skill set value "halberd"
function sanguosha:skill/select with storage sanguosha:runtime frame
