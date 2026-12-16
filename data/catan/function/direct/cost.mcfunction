function catan:direct/private
$data modify storage catan:direct cost set value $(cost)
# 原中文：["$(label)材料不足："]
$data modify storage catan:direct failure set value {text:{"translate":"fimel_card.game.21.catan.direct.cost.text_001","fallback":"%1$s材料不足：","with":[$(label)],color:"red",extra:[]}}
execute store result score #cost_have ca_ctx run data get storage catan:ui hand.resources[0]
execute store result score #cost_need ca_ctx run data get storage catan:direct cost[0]
execute if score #cost_have ca_ctx < #cost_need ca_ctx run scoreboard players set #direct_ready ca_ctx 0
execute store result storage catan:direct shortage.have int 1 run scoreboard players get #cost_have ca_ctx
scoreboard players operation #cost_need ca_ctx -= #cost_have ca_ctx
execute store result storage catan:direct shortage.need int 1 run scoreboard players get #cost_need ca_ctx
# 原中文：["木材"]
data modify storage catan:direct shortage.name set value "fimel_card.game.21.catan.direct.cost.value_001"
execute if score #cost_need ca_ctx matches 1.. run function catan:direct/cost_line with storage catan:direct shortage
execute store result score #cost_have ca_ctx run data get storage catan:ui hand.resources[1]
execute store result score #cost_need ca_ctx run data get storage catan:direct cost[1]
execute if score #cost_have ca_ctx < #cost_need ca_ctx run scoreboard players set #direct_ready ca_ctx 0
execute store result storage catan:direct shortage.have int 1 run scoreboard players get #cost_have ca_ctx
scoreboard players operation #cost_need ca_ctx -= #cost_have ca_ctx
execute store result storage catan:direct shortage.need int 1 run scoreboard players get #cost_need ca_ctx
# 原中文：["砖块"]
data modify storage catan:direct shortage.name set value "fimel_card.game.21.catan.direct.cost.value_002"
execute if score #cost_need ca_ctx matches 1.. run function catan:direct/cost_line with storage catan:direct shortage
execute store result score #cost_have ca_ctx run data get storage catan:ui hand.resources[2]
execute store result score #cost_need ca_ctx run data get storage catan:direct cost[2]
execute if score #cost_have ca_ctx < #cost_need ca_ctx run scoreboard players set #direct_ready ca_ctx 0
execute store result storage catan:direct shortage.have int 1 run scoreboard players get #cost_have ca_ctx
scoreboard players operation #cost_need ca_ctx -= #cost_have ca_ctx
execute store result storage catan:direct shortage.need int 1 run scoreboard players get #cost_need ca_ctx
# 原中文：["羊毛"]
data modify storage catan:direct shortage.name set value "fimel_card.game.21.catan.direct.cost.value_003"
execute if score #cost_need ca_ctx matches 1.. run function catan:direct/cost_line with storage catan:direct shortage
execute store result score #cost_have ca_ctx run data get storage catan:ui hand.resources[3]
execute store result score #cost_need ca_ctx run data get storage catan:direct cost[3]
execute if score #cost_have ca_ctx < #cost_need ca_ctx run scoreboard players set #direct_ready ca_ctx 0
execute store result storage catan:direct shortage.have int 1 run scoreboard players get #cost_have ca_ctx
scoreboard players operation #cost_need ca_ctx -= #cost_have ca_ctx
execute store result storage catan:direct shortage.need int 1 run scoreboard players get #cost_need ca_ctx
# 原中文：["粮食"]
data modify storage catan:direct shortage.name set value "fimel_card.game.21.catan.direct.cost.value_004"
execute if score #cost_need ca_ctx matches 1.. run function catan:direct/cost_line with storage catan:direct shortage
execute store result score #cost_have ca_ctx run data get storage catan:ui hand.resources[4]
execute store result score #cost_need ca_ctx run data get storage catan:direct cost[4]
execute if score #cost_have ca_ctx < #cost_need ca_ctx run scoreboard players set #direct_ready ca_ctx 0
execute store result storage catan:direct shortage.have int 1 run scoreboard players get #cost_have ca_ctx
scoreboard players operation #cost_need ca_ctx -= #cost_have ca_ctx
execute store result storage catan:direct shortage.need int 1 run scoreboard players get #cost_need ca_ctx
# 原中文：["矿石"]
data modify storage catan:direct shortage.name set value "fimel_card.game.21.catan.direct.cost.value_005"
execute if score #cost_need ca_ctx matches 1.. run function catan:direct/cost_line with storage catan:direct shortage
execute unless score #direct_ready ca_ctx matches 1 run function catan:hud/notice with storage catan:direct failure
