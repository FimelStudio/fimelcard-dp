execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 44 run return run function sanguosha:audio/skill_sunce_yinghun
execute store result score #voice sgs_ctx run random value 1..2
execute if score #voice sgs_ctx matches 1 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.skill.yinghun1 master @s ~ ~ ~ 0.65
execute if score #voice sgs_ctx matches 2 as @a[tag=sgs.audience] at @s run playsound card:sanguosha.skill.yinghun2 master @s ~ ~ ~ 0.65
