execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_chain matches 0 run scoreboard players set #chain_state sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_chain matches 1 run scoreboard players set #chain_state sgs_ctx 0
scoreboard players operation @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_chain = #chain_state sgs_ctx
function sanguosha:system/bump
scoreboard players operation #victim sgs_ctx = @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_seat
execute as @a[tag=sgs.audience] if score @s sgs_seat = #victim sgs_ctx at @s run function sanguosha:feedback/chain_player
# 原中文：["解除横置。"]
data modify storage sanguosha:runtime chat_chain_state set value {"translate":"fimel_card.game.24.sanguosha.trick.iron_chain.text_001","fallback":"解除横置。",color:"green"}
# 原中文：["被铁索连环横置。"]
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_chain matches 1 run data modify storage sanguosha:runtime chat_chain_state set value {"translate":"fimel_card.game.24.sanguosha.trick.iron_chain.text_002","fallback":"被铁索连环横置。",color:"yellow"}
# 原中文：["[三国杀] "]
tellraw @a[tag=sgs.audience] [{"translate":"fimel_card.game.24.sanguosha.trick.iron_chain.text_003","fallback":"[三国杀] ",color:"gold"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.target,limit=1]",interpret:true},{nbt:"chat_chain_state",storage:"sanguosha:runtime",interpret:true}]
