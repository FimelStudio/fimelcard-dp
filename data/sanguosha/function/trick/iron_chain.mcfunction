execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_chain matches 0 run scoreboard players set #chain_state sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_chain matches 1 run scoreboard players set #chain_state sgs_ctx 0
scoreboard players operation @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_chain = #chain_state sgs_ctx
function sanguosha:system/bump

scoreboard players operation #victim sgs_ctx = @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_seat
execute as @a[tag=sgs.audience] if score @s sgs_seat = #victim sgs_ctx at @s run function sanguosha:feedback/chain_player

data modify storage sanguosha:runtime chat_chain_state set value {text:"解除横置。",color:"green"}
execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_chain matches 1 run data modify storage sanguosha:runtime chat_chain_state set value {text:"被铁索连环横置。",color:"yellow"}
tellraw @a[tag=sgs.audience] [{text:"[三国杀] ",color:"gold"},{nbt:"data.sgs.name",entity:"@e[type=minecraft:marker,tag=sgs.target,limit=1]",interpret:true},{nbt:"chat_chain_state",storage:"sanguosha:runtime",interpret:true}]
