scoreboard players set #quhu_auto sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 run function sanguosha:ext/quhu_candidate
