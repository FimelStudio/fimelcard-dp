$execute if predicate {condition:"minecraft:value_check",value:$(chain_damage),range:1} run return 0
execute if data storage sanguosha:runtime frame{element:"normal"} run return 0
execute unless score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_chain matches 1 run return 0
scoreboard players set @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_chain 0
function sanguosha:feedback/chain_released
data modify storage sanguosha:runtime chain set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime chain.fn set value "sanguosha:damage/chain_one"
data modify storage sanguosha:runtime chain.chain_damage set value 1
data modify storage sanguosha:runtime chain.ignore_armor set value 0
scoreboard players operation #chain_start sgs_ctx = @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_order
scoreboard players operation #chain_scan sgs_ctx = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_count
function sanguosha:damage/chain_loop
function sanguosha:system/dirty
