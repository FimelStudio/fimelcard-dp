scoreboard players add #lightning_order sgs_ctx 1
execute if score #lightning_order sgs_ctx >= @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_count run scoreboard players set #lightning_order sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_order = #lightning_order sgs_ctx unless data entity @s data.sgs.judges[{as_key:"lightning"}] unless data entity @s data.sgs.hero.skills[{key:"weimu"}] run function sanguosha:judge/lightning_move with storage sanguosha:runtime frame
